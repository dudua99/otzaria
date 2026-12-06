// A delete may succeed before ListArtifacts stops returning its tombstone.
// Wait only for the exact artifact whose successful deletion we just observed.
async function waitForNoTemporaryArtifact(client, prefix, allowedDeleted = null, options = {}) {
  const timeoutMs = options.timeoutMs ?? 120000;
  const pollMs = options.pollMs ?? 2000;
  const log = options.log ?? (()=>{});
  const deadline = Date.now()+timeoutMs;
  let announced = false;
  while (true) {
    const result = await client.listArtifacts();
    const pending = result.artifacts.filter(a=>a.name.startsWith(prefix));
    const foreign = pending.filter(a=>!allowedDeleted || a.id!==allowedDeleted.id || a.name!==allowedDeleted.name);
    if (foreign.length) throw new Error('Foreign temporary artifact blocks publication: '+foreign.map(a=>`${a.id}:${a.name}`).join(','));
    if (!pending.length) return;
    if (Date.now()>=deadline) throw new Error('Timed out waiting for the acknowledged deleted artifact to disappear from the list');
    if (!announced) {log(`Waiting for deleted artifact ${allowedDeleted.id} to disappear from ListArtifacts`);announced=true;}
    await new Promise(resolve=>setTimeout(resolve,pollMs));
  }
}

// Transport only. The original Full artifact is read-only and never deleted.
module.exports = async ({github, context, core}) => {
  const fs = require('fs');
  const path = require('path');
  const crypto = require('crypto');
  const {Transform} = require('stream');
  const {pipeline} = require('stream/promises');
  const {pathToFileURL} = require('url');
  const SOURCE_COMMIT = '101532a5af1093b7d8cae314f4a06a9fdf822d69';
  const SOURCE_RUN = 47699207540;
  const SOURCE_ARTIFACT = 16008663759;
  const SOURCE_SIZE = 8443096434;
  const SOURCE_SHA = '79231bfcfce96a5c862bb1d77ca2ead425c07ea247f7ce5acc2ad46f5456436a';
  const WINDOW_BYTES = 480000000;
  const CONNECTOR_LIMIT = 536870912;
  const ACK_BRANCH = 'build/windows-offline-20261206-101532a';
  const ACK_PATH = 'tool/offline_delivery_20261206/transfer-ack.json';
  const PREFIX = 'otzaria-drive-window-';
  const START_SEQUENCE = 9;
  const RESUME = {
    previousTransferRunId:47701798505,
    previousWorkflowCommit:'ea285e10b0306730bba1c88731030273039363e1',
    ackBlobSha:'bde4a41fd71161122450b651be41bc6d3e486c67',
    prefixBytes:4320000000,
    prefixSha256:'922add346f71f07de58c1c3df2ec085bb30dba46efdddf944ef18ce89183b620',
    sequence:8,offset:3840000000,size:480000000,windowArtifactId:16010591055,
    windowSha256:'ca99b4fbda980594f47f391d4f786a24efc705774368c3d31a6a467ad5e1f3f3',
  };
  const root = process.env.OTZARIA_TRANSFER_ROOT;
  const input = path.join(root, 'Full-Original.outer.zip');
  const runId = Number(process.env.GITHUB_RUN_ID);
  const sdk = path.join(root, 'artifact-client', 'node_modules', '@actions', 'artifact');
  const pkg = JSON.parse(fs.readFileSync(path.join(sdk, 'package.json'), 'utf8'));
  if (pkg.name !== '@actions/artifact' || pkg.version !== '6.3.1') throw new Error('Unexpected artifact SDK version');
  const {DefaultArtifactClient} = await import(pathToFileURL(path.join(sdk, 'lib', 'artifact.js')).href);
  const client = new DefaultArtifactClient();
  if (!Number.isSafeInteger(runId) || runId <= 0 || fs.statSync(input).size !== SOURCE_SIZE) throw new Error('Invalid original input or transfer run');
  const wholeHasher = crypto.createHash('sha256');
  for await (const block of fs.createReadStream(input, {highWaterMark: 4*1024*1024})) wholeHasher.update(block);
  if (wholeHasher.digest('hex') !== SOURCE_SHA) throw new Error('Original outer ZIP changed after download validation');
  const {data:previousRun}=await github.rest.actions.getWorkflowRun({owner:'dudua99',repo:'otzaria',run_id:RESUME.previousTransferRunId});
  if (previousRun.head_sha!==RESUME.previousWorkflowCommit || previousRun.status!=='completed' || previousRun.conclusion!=='failure') throw new Error('Unexpected prior relay identity or state');
  const oldArtifacts=await github.paginate(github.rest.actions.listWorkflowRunArtifacts,{owner:'dudua99',repo:'otzaria',run_id:RESUME.previousTransferRunId,per_page:100});
  if (oldArtifacts.some(a=>!a.expired&&a.name.startsWith(PREFIX))) throw new Error('Prior relay still has a temporary window; it will not be deleted by this continuation');
  const anchorResponse=await github.rest.repos.getContent({owner:'dudua99',repo:'otzaria',path:ACK_PATH,ref:ACK_BRANCH});
  const anchorFile=anchorResponse.data;
  if (Array.isArray(anchorFile)||anchorFile.type!=='file'||anchorFile.encoding!=='base64'||anchorFile.sha!==RESUME.ackBlobSha) throw new Error('The pinned resume ACK8 changed');
  const anchor=JSON.parse(Buffer.from(anchorFile.content,'base64').toString('utf8'));
  const anchorExpected={schemaVersion:1,status:'stored-and-verified',transferRunId:RESUME.previousTransferRunId,
    sourceCommit:SOURCE_COMMIT,sourceRunId:SOURCE_RUN,sourceArtifactId:SOURCE_ARTIFACT,sourceArtifactSize:SOURCE_SIZE,sourceArtifactSha256:SOURCE_SHA,
    sequence:RESUME.sequence,offset:RESUME.offset,size:RESUME.size,windowArtifactId:RESUME.windowArtifactId,windowSha256:RESUME.windowSha256};
  if (Object.keys(anchorExpected).some(key=>anchor[key]!==anchorExpected[key])||RESUME.prefixBytes!==START_SEQUENCE*WINDOW_BYTES) throw new Error('Resume anchor does not describe the verified first nine windows');
  const prefixHasher=crypto.createHash('sha256');
  for await (const block of fs.createReadStream(input,{start:0,end:RESUME.prefixBytes-1,highWaterMark:4*1024*1024})) prefixHasher.update(block);
  if (prefixHasher.digest('hex')!==RESUME.prefixSha256) throw new Error('Verified receiver prefix differs from the original artifact');
  await waitForNoTemporaryArtifact(client,PREFIX);
  const report = {
    schemaVersion: 1, transferRunId: runId,
    method: 'verified-ci-window-copy',
    sourceCommit: SOURCE_COMMIT, sourceRunId: SOURCE_RUN,
    sourceArtifactId: SOURCE_ARTIFACT, sourceArtifactSize: SOURCE_SIZE,
    sourceArtifactSha256: SOURCE_SHA, windowBytes: WINDOW_BYTES,
    connectorLimitBytes: CONNECTOR_LIMIT,
    ackRepository: 'dudua99/otzaria', ackBranch: ACK_BRANCH, ackPath: ACK_PATH,
    resumedFrom:RESUME,firstSequence:START_SEQUENCE,expectedTotalWindowCount:Math.ceil(SOURCE_SIZE/WINDOW_BYTES),
    windows: [], complete: false,
  };
  function saveReport() {
    const target = path.join(root, 'Relay-Receipt.json');
    const tmp = target + '.writing';
    const fd = fs.openSync(tmp, 'w');
    try { fs.writeFileSync(fd, JSON.stringify(report, null, 2)+'\n'); fs.fsyncSync(fd); }
    finally { fs.closeSync(fd); }
    fs.renameSync(tmp, target);
  }
  const count = Math.ceil(SOURCE_SIZE / WINDOW_BYTES);
  let lastDeleted = null;
  for (let sequence = START_SEQUENCE; sequence < count; sequence++) {
    const offset = sequence * WINDOW_BYTES;
    const size = Math.min(WINDOW_BYTES, SOURCE_SIZE-offset);
    const fileName = `Otzaria-Full-101532a.outer.zip.window-${String(sequence).padStart(3,'0')}.bin`;
    const windowPath = path.join(root, fileName);
    const hasher = crypto.createHash('sha256');
    const tap = new Transform({transform(chunk, _encoding, done) {hasher.update(chunk);done(null,chunk);}});
    await pipeline(fs.createReadStream(input,{start:offset,end:offset+size-1,highWaterMark:4*1024*1024}), tap, fs.createWriteStream(windowPath,{flags:'wx'}));
    if (fs.statSync(windowPath).size !== size || size <= 0 || size > WINDOW_BYTES) throw new Error('Window length mismatch');
    const windowSha256 = hasher.digest('hex');
    const name = `${PREFIX}${String(sequence).padStart(3,'0')}-${offset}-${size}-${windowSha256}`;
    await waitForNoTemporaryArtifact(client,PREFIX,lastDeleted,{log:message=>core.info(message)});
    const uploaded = await client.uploadArtifact(name,[windowPath],root,{compressionLevel:0,retentionDays:1});
    if (!uploaded.id || uploaded.id === SOURCE_ARTIFACT || !uploaded.size || uploaded.size >= CONNECTOR_LIMIT) throw new Error('Temporary artifact identity/size exceeds the connector contract');
    const offer = {sequence,offset,size,windowSha256,windowArtifactId:uploaded.id,
      artifactName:name,memberName:fileName,artifactArchiveSize:uploaded.size,
      artifactArchiveDigest:uploaded.digest,publishedAt:new Date().toISOString(),acknowledged:false,deleted:false};
    report.windows.push(offer);saveReport();
    core.info('WINDOW_READY '+JSON.stringify(offer));
    const expected = {schemaVersion:1,status:'stored-and-verified',transferRunId:runId,
      sourceCommit:SOURCE_COMMIT,sourceRunId:SOURCE_RUN,sourceArtifactId:SOURCE_ARTIFACT,sourceArtifactSize:SOURCE_SIZE,
      sourceArtifactSha256:SOURCE_SHA,sequence,offset,size,windowSha256,windowArtifactId:uploaded.id};
    const deadline = Date.now()+25*60*1000;
    let accepted = false;
    let lastRejected = '';
    while (Date.now()<deadline) {
      try {
        const response = await github.rest.repos.getContent({owner:'dudua99',repo:'otzaria',path:ACK_PATH,ref:ACK_BRANCH});
        const data = response.data;
        if (Array.isArray(data) || data.type !== 'file' || data.encoding !== 'base64' || data.size > 16384) throw new Error('Unexpected ACK resource');
        const ack = JSON.parse(Buffer.from(data.content,'base64').toString('utf8'));
        const mismatches = Object.keys(expected).filter(key=>ack[key]!==expected[key]);
        if (!mismatches.length) {
          offer.acknowledged = true;offer.ackBlobSha = data.sha;offer.acknowledgedAt = new Date().toISOString();
          accepted = true;saveReport();break;
        }
        const label = `${ack.transferRunId}:${ack.sequence}:${mismatches.join(',')}`;
        if (label !== lastRejected) {core.info('Waiting for a matching durable-copy ACK; rejected fields: '+mismatches.join(','));lastRejected=label;}
      } catch (error) {
        if (error.status !== 404) throw error;
      }
      await new Promise(resolve=>setTimeout(resolve,15000));
    }
    if (!accepted) throw new Error(`ACK deadline reached for window ${sequence}; the pending artifact is retained for its one-day TTL`);
    // No findBy option: official SDK scopes both lookup and deletion to this run.
    // The name/id was created above and is never a source artifact or another build.
    const found = await client.getArtifact(name);
    if (found.artifact.id !== uploaded.id || !name.startsWith(PREFIX) || uploaded.id === SOURCE_ARTIFACT) throw new Error('Refusing deletion: temporary artifact identity changed');
    const deleted = await client.deleteArtifact(name);
    if (deleted.id !== uploaded.id) throw new Error('SDK deletion receipt has an unexpected artifact ID');
    offer.deleted = true;offer.deletedAt = new Date().toISOString();saveReport();
    lastDeleted={id:uploaded.id,name};
    await waitForNoTemporaryArtifact(client,PREFIX,lastDeleted,{log:message=>core.info(message)});
    offer.deletionVisibilityConfirmedAt=new Date().toISOString();saveReport();
    fs.unlinkSync(windowPath);
    core.info(`WINDOW_ACKNOWLEDGED_AND_REMOVED ${sequence} ${uploaded.id}`);
  }
  report.complete = true;report.completedAt = new Date().toISOString();saveReport();
  core.info('Continuation windows9..17 were durably acknowledged; the first nine windows were verified by the pinned prefix; no temporary window artifact remains');
  await core.summary.addHeading('Original Full archive transferred').addRaw(
    `Original artifact: ${SOURCE_ARTIFACT}\n\nOriginal outer ZIP SHA256: ${SOURCE_SHA}\n\nContinuation windows acknowledged and removed: ${count-START_SEQUENCE}\n\nPreviously verified prefix: ${RESUME.prefixBytes} bytes, SHA256 ${RESUME.prefixSha256}\n\nThe original Full artifact was not modified.\n`
  ).write();
};
module.exports.waitForNoTemporaryArtifact=waitForNoTemporaryArtifact;
