import base64
import gzip
import hashlib
import json
from pathlib import Path
import textwrap
import yaml

HERE = Path(__file__).resolve().parent
BRANCH = 'build/windows-offline-20261206-101532a'
WORKFLOW = '.github/workflows/transfer-full-20261206-resume9.yml'

class Literal(str):
    pass
class Dumper(yaml.SafeDumper):
    pass
Dumper.add_representer(Literal, lambda d, v: d.represent_scalar('tag:yaml.org,2002:str',v,style='|'))
def run(name, text, shell='pwsh', **extra):
    return {'name':name,'shell':shell,'run':Literal(textwrap.dedent(text).strip()+'\n'),**extra}

def main():
    files = {name:(HERE/name).read_text() for name in ('download_original_artifact.py','relay_windows.cjs')}
    packed = gzip.compress(json.dumps(files,separators=(',',':')).encode(),mtime=0)
    payload = base64.b64encode(packed).decode()
    checksum = hashlib.sha256(packed).hexdigest()
    steps = [
        run('Block cloud metadata access', r'''
            $ErrorActionPreference='Stop'
            New-NetFirewallRule -DisplayName 'Otzaria relay metadata block' -Direction Outbound -Action Block -RemoteAddress 169.254.169.254 -Profile Any | Out-Null
        '''),
        run('Create one isolated transfer workspace on the largest free volume',r'''
            $ErrorActionPreference='Stop'
            $drive = [IO.DriveInfo]::GetDrives() | Where-Object {$_.IsReady -and $_.DriveType -eq 'Fixed'} | Sort-Object AvailableFreeSpace -Descending | Select-Object -First 1
            if (-not $drive -or $drive.AvailableFreeSpace -lt 12GB) {throw 'At least12GiB free is required for the original artifact ZIP and one temporary window'}
            $root=Join-Path $drive.RootDirectory.FullName ('OtzariaRelay-'+$env:GITHUB_RUN_ID+'-'+$env:GITHUB_RUN_ATTEMPT)
            if (Test-Path -LiteralPath $root) {throw 'Refusing to reuse an existing relay workspace'}
            New-Item -ItemType Directory -Path $root | Out-Null
            New-Item -ItemType Directory -Path (Join-Path $root 'artifact-client') | Out-Null
            "OTZARIA_TRANSFER_ROOT=$root" | Out-File -FilePath $env:GITHUB_ENV -Append
            Write-Host "Transfer workspace: $root; available bytes: $($drive.AvailableFreeSpace)"
            python -c "import sys; assert sys.version_info >= (3,11); print(sys.version)"
            if ($LASTEXITCODE -ne 0) {throw 'Python3.11+ required'}
        '''),
        {'name':'Set up the Node runtime used by the official artifact SDK','uses':'actions/setup-node@v6','with':{'node-version':'24'}},
        run('Materialize checksum-pinned transport code',f'''
            import base64,gzip,hashlib,json,os,py_compile
            from pathlib import Path
            blob=base64.b64decode('{payload}',validate=True)
            assert hashlib.sha256(blob).hexdigest()=='{checksum}'
            root=Path(os.environ['OTZARIA_TRANSFER_ROOT'])
            for name,content in json.loads(gzip.decompress(blob)).items():
                assert Path(name).name==name
                path=root/name
                path.write_text(content,encoding='utf-8',newline='')
                if name.endswith('.py'):py_compile.compile(str(path),doraise=True)
        ''',shell='python'),
        {'name':'Verify the exact successful original Full artifact','uses':'actions/github-script@v8','with':{'script':Literal('''
const {data:run}=await github.rest.actions.getWorkflowRun({owner:'dudua99',repo:'otzaria',run_id:47699207540});
if (run.head_sha!=='5cfa56746328c193f0040d1d8183aeb9d266cebb'||run.status!=='completed'||run.conclusion!=='success') throw new Error('Original Full build identity mismatch');
const {data:artifact}=await github.rest.actions.getArtifact({owner:'dudua99',repo:'otzaria',artifact_id:16008663759});
if (artifact.name!=='Otzaria-Full-101532a-Official-Installer'||artifact.size_in_bytes!==8443096434||artifact.digest!=='sha256:79231bfcfce96a5c862bb1d77ca2ead425c07ea247f7ce5acc2ad46f5456436a'||artifact.expired||artifact.workflow_run.id!==47699207540) throw new Error('Original Full artifact receipt mismatch');
core.info('Exact original Full artifact verified. Source artifact is read-only.');
'''.strip()+'\n')}},
        run('Install the pinned official GitHub artifact SDK',r'''
            $ErrorActionPreference='Stop'
            npm install --prefix (Join-Path $env:OTZARIA_TRANSFER_ROOT 'artifact-client') --ignore-scripts --no-audit --no-fund @actions/artifact@6.3.1
            if ($LASTEXITCODE -ne 0) {throw 'Official artifact SDK install failed'}
            node --check (Join-Path $env:OTZARIA_TRANSFER_ROOT 'relay_windows.cjs')
            if ($LASTEXITCODE -ne 0) {throw 'Relay script syntax check failed'}
        '''),
        run('Stream and verify the original outer ZIP without forwarding API credentials',r'''
            python (Join-Path $env:OTZARIA_TRANSFER_ROOT 'download_original_artifact.py')
            if ($LASTEXITCODE -ne 0) {throw 'Original archive download/verification failed'}
        ''',env={'GH_TOKEN':'${{ github.token }}'}),
        {'name':'Relay one window at a time and wait for durable-copy ACK','uses':'actions/github-script@v8','with':{'script':Literal('''
const path=require('path');
const relay=require(path.join(process.env.OTZARIA_TRANSFER_ROOT,'relay_windows.cjs'));
await relay({github,context,core});
'''.strip()+'\n')}},
        {'name':'Save the small completed transfer receipt after all temporary windows are gone','uses':'actions/upload-artifact@v7.0.2','with':{
            'name':'Otzaria-Drive-Relay-Receipt','path':'${{ env.OTZARIA_TRANSFER_ROOT }}/Relay-Receipt.json',
            'compression-level':0,'retention-days':1,'if-no-files-found':'error',
        }},
    ]
    document = {
        'name':'Continue original Full - windows9 through17',
        'on':{'push':{'branches':[BRANCH],'paths':[WORKFLOW]}},
        'permissions':{'contents':'read','actions':'read'},
        'concurrency':{'group':'otzaria-full-relay-20261206-${{ github.ref }}','cancel-in-progress':False},
        'env':{'PYTHONUTF8':'1'},
        'jobs':{'relay_original_artifact':{'runs-on':'windows-latest','timeout-minutes':360,'steps':steps}},
    }
    output=HERE/'transfer-full-20261206-resume9.yml'
    output.write_text(yaml.dump(document,Dumper=Dumper,allow_unicode=True,sort_keys=False,width=120),encoding='utf-8')
    parsed=yaml.safe_load(output.read_text())
    for step in parsed['jobs']['relay_original_artifact']['steps']:
        assert len(step.get('run',''))<=21000
        if step.get('shell')=='python':compile(step['run'],step['name'],'exec')
    report={'path':str(output),'bytes':output.stat().st_size,'sha256':hashlib.sha256(output.read_bytes()).hexdigest(),'bundleSha256':checksum,'largestRunBlock':max(len(s.get('run','')) for s in steps)}
    (HERE/'workflow-generation-report.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()
