"""Create a tiny audited payload for the mocked local controller tests."""
import hashlib
import json
from pathlib import Path
import sys
import zipfile
import artifact_transfer as transfer

root = Path(sys.argv[1]).resolve()
root.mkdir(parents=True, exist_ok=True)
payload = bytes(range(256)) * 6
archive = root / 'fixture-actions.zip'
receipt = root / 'fixture-receipt.json'
with zipfile.ZipFile(archive, 'w', compression=zipfile.ZIP_STORED) as output:
    output.writestr('Full-Fixture.zip', payload)
transfer.atomic_json(receipt, {'schemaVersion': 1, 'kind': 'github-artifact', 'sourceCommit': 'a' * 40,
    'runId': 7, 'path': str(archive), 'artifact': {'id': 11, 'name': 'fixture',
    'size': archive.stat().st_size, 'sha256': hashlib.sha256(archive.read_bytes()).hexdigest()}})
transfer.audit(archive, receipt, 'Full-Fixture.zip', len(payload), hashlib.sha256(payload).hexdigest(),
               root / 'checkpoint.json', part_size=256)
print(json.dumps({'helper': str(Path(transfer.__file__).resolve()), 'checkpoint': str(root / 'checkpoint.json'),
    'stageDir': str(root / 'staged'), 'journal': str(root / 'journal.json'), 'inflight': str(root / 'inflight.json'),
    'folderId': 'fixture_private_folder', 'batchParts': 6, 'maxBatches': 1}))
