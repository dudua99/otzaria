// Generic sequential relay controller. Runtime config supplies local paths and
// repository/branch/ACK path. The receiver alone determines when ACK is safe.
const quote = value => "'" + String(value).replaceAll("'", "'\\''") + "'";
const unwrap = result => {
  if (result?.isError) throw new Error('Connector returned an error; no ACK was issued');
  let value = result?.structuredContent;
  while (value?.structuredContent) value = value.structuredContent;
  if (!value) throw new Error('Missing structured connector response');
  return value;
};
async function finishCommand(result) {
  let output = result.output;
  while (result.session_id) {
    result = await tools.write_stdin({session_id: result.session_id, chars: '', yield_time_ms: 1000, max_output_tokens: 5000});
    output += result.output;
  }
  if (result.exit_code !== 0) throw new Error('Local transfer validation failed: ' + output.slice(0, 2500));
  return JSON.parse(output);
}
async function command(args) {
  return finishCommand(await tools.exec_command({cmd: args.map(quote).join(' '), yield_time_ms: 1000, max_output_tokens: 5000}));
}
async function readJson(path) {
  return command(['python', '-c', 'import sys;from pathlib import Path;p=Path(sys.argv[1]);print(p.read_text(encoding="utf-8-sig") if p.exists() else "null")', path]);
}
const cfg = await readJson(config.receiverConfig);
if (!cfg || cfg.schemaVersion !== 1) throw new Error('Missing receiver configuration');
const inputDirectory = cfg.output.slice(0, cfg.output.lastIndexOf('/'));
const ackJournal = config.ackJournal ?? inputDirectory + '/window-ack-journal.json';
const total = Math.ceil(cfg.sourceSize / cfg.windowBytes);
const same = (a, b) => JSON.stringify(Object.fromEntries(Object.entries(a).sort())) === JSON.stringify(Object.fromEntries(Object.entries(b).sort()));
async function acknowledge(ack) {
  if (ack.transferRunId !== cfg.transferRunId || ack.sourceArtifactId !== cfg.sourceArtifactId || ack.sourceArtifactSize !== cfg.sourceSize || ack.sourceArtifactSha256 !== cfg.sourceArtifactSha256 || ack.status !== 'stored-and-verified') throw new Error('Receiver ACK identity mismatch');
  const current = unwrap(await tools.mcp__codex_apps__github_fetch_file({repository_full_name: config.repository, path: config.ackPath, ref: config.branch, encoding: 'utf-8'}));
  const old = JSON.parse(current.content);
  let commitSha = null;
  if (!same(old, ack)) {
    if (old.transferRunId === cfg.transferRunId && old.sequence >= ack.sequence) throw new Error('Refusing to overwrite a different ACK at this sequence or later');
    if (typeof current.sha !== 'string') throw new Error('ACK has no current blob SHA');
    const write = unwrap(await tools.mcp__codex_apps__github_update_file({repository_full_name: config.repository, branch: config.branch, path: config.ackPath, sha: current.sha,
      content: JSON.stringify(ack, null, 2) + '\n', message: 'chore: acknowledge verified transfer window ' + String(ack.sequence).padStart(3, '0') + ' [skip ci]'}));
    commitSha = write.commit_sha;
  }
  const reread = unwrap(await tools.mcp__codex_apps__github_fetch_file({repository_full_name: config.repository, path: config.ackPath, ref: config.branch, encoding: 'utf-8'}));
  if (!same(JSON.parse(reread.content), ack)) throw new Error('ACK readback differs from the verified local window');
  const row = {sequence: ack.sequence, commitSha, contentSha: reread.sha, ack, readbackVerified: true, verifiedAt: new Date().toISOString()};
  const code = 'import importlib.util,json,sys;from pathlib import Path;s=importlib.util.spec_from_file_location("transfer",sys.argv[1]);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);p=Path(sys.argv[2]);v=json.loads(sys.argv[3]);d=m.read_json(p) if p.exists() else {"schemaVersion":1,"transferRunId":v["ack"]["transferRunId"],"acks":{}};old=d["acks"].get(str(v["sequence"]));v["commitSha"]=v["commitSha"] or (old or {}).get("commitSha");d["acks"][str(v["sequence"])]=v;m.atomic_json(p,d);print(json.dumps({"ackedWindows":len(d["acks"])}))';
  await command(['python', '-c', code, config.helper, ackJournal, JSON.stringify(row)]);
}
let state = await readJson(cfg.journal);
if (!state?.windows?.length) throw new Error('Initialize and validate the first window before this continuation loop');
// Recover a stop between durable local storage and remote acknowledgment.
const lastAck = await command(['python', config.receiver, '--config', config.receiverConfig, 'ack', '--sequence', String(state.windows.length - 1)]);
if (lastAck.transferRunId === cfg.transferRunId) await acknowledge(lastAck);
else if (!cfg.allowedPriorTransferRunIds?.includes(lastAck.transferRunId) || !state.continuations?.length) throw new Error('Unapproved earlier relay prefix');
let completedThisRun = 0;
while (state.windows.length < total && completedThisRun < (config.maxWindows ?? total)) {
  const sequence = state.windows.length;
  let artifact = null;
  const pollStarted = Date.now();
  while (!artifact) {
    const listing = unwrap(await tools.mcp__codex_apps__github_fetch_workflow_run_artifacts({repo_full_name: config.repository, run_id: cfg.transferRunId}));
    if (!Array.isArray(listing.artifacts)) throw new Error('Missing relay artifact list');
    const windows = listing.artifacts.filter(x => /^otzaria-drive-window-/.test(x.name));
    if (windows.length > 1) throw new Error('Relay published more than one temporary artifact');
    if (windows.length) {
      const candidate = windows[0];
      const parsed = /^otzaria-drive-window-([0-9]{3})-([0-9]+)-([0-9]+)-([0-9a-f]{64})$/.exec(candidate.name);
      if (!parsed) throw new Error('Invalid relay artifact name');
      const index = Number(parsed[1]);
      if (index > sequence) throw new Error('Relay skipped an unreceived window');
      if (index === sequence) {
        if (candidate.expired || candidate.size_in_bytes > 536870912 || candidate.workflow_run?.id !== cfg.transferRunId || candidate.workflow_run?.head_sha !== config.relayCommit || !/^sha256:[0-9a-f]{64}$/.test(candidate.digest)) throw new Error('Unexpected relay artifact identity or size');
        artifact = candidate;
        break;
      }
    }
    if (Date.now() - pollStarted > 12 * 60 * 1000) throw new Error('No next relay artifact after twelve minutes');
    await new Promise(resolve => setTimeout(resolve, 10000));
  }
  const started = Date.now();
  notify({phase: 'fetching-window', sequence, total, artifactId: artifact.id, archiveBytes: artifact.size_in_bytes});
  const referenceResult = await tools.mcp__codex_apps__github_download_workflow_artifact({repo_full_name: config.repository, artifact_id: artifact.id, file_name: 'otzaria-transfer-window-' + String(sequence).padStart(3, '0') + '.zip'});
  const reference = unwrap(referenceResult);
  const outer = referenceResult.structuredContent;
  const url = reference.download_url ?? reference.file_uri?.download_url ?? outer?.file_uri?.download_url;
  if (typeof url !== 'string') throw new Error('Artifact connector returned no provider URL');
  const referenceSeconds = (Date.now() - started) / 1000;
  const suffix = String(sequence).padStart(3, '0');
  const archive = inputDirectory + '/window-' + suffix + '.zip';
  const receipt = inputDirectory + '/window-' + suffix + '-download.json';
  const plan = {schemaVersion: 1, run_id: cfg.transferRunId, artifact: {id: artifact.id, name: artifact.name, size: artifact.size_in_bytes, sha256: artifact.digest.slice(7), download_url: url}};
  const downloadStarted = Date.now();
  const child = await tools.exec_command({cmd: ['python', config.helper, 'download', '--output', archive, '--receipt', receipt, '--source-commit', cfg.sourceCommit].map(quote).join(' '), tty: true, yield_time_ms: 1000, max_output_tokens: 5000});
  if (!child.session_id) throw new Error('Download process did not wait for its hidden stdin plan');
  await finishCommand(await tools.write_stdin({session_id: child.session_id, chars: JSON.stringify(plan) + '\n', yield_time_ms: 1000, max_output_tokens: 5000}));
  const downloadSeconds = (Date.now() - downloadStarted) / 1000;
  const verified = await command(['python', config.receiver, '--config', config.receiverConfig, 'receive', '--archive', archive, '--download-receipt', receipt, '--delete-window-archive']);
  if (verified.ack.sequence !== sequence || verified.ack.windowArtifactId !== artifact.id) throw new Error('Receiver returned another window');
  await acknowledge(verified.ack);
  state = await readJson(cfg.journal);
  completedThisRun++;
  notify({phase: 'window-acknowledged', storedWindows: state.windows.length, total, storedBytes: state.nextOffset, sourceBytes: cfg.sourceSize, connectorSeconds: referenceSeconds, localDownloadSeconds: downloadSeconds});
}
return {storedWindows: state.windows.length, total, storedBytes: state.nextOffset, complete: state.windows.length === total};
