// Transport orchestration for functions.exec. Inputs: tools, config, notify.
// Folder IDs, local paths and receipts are supplied at runtime, never embedded.
// No installer is executed, no sharing is changed, and no remote file is edited.
const required = ['helper', 'checkpoint', 'stageDir', 'journal', 'inflight', 'folderId'];
for (const key of required) {
  if (typeof config[key] !== 'string' || !config[key]) throw new Error('Missing config: ' + key);
}
if (!/^[A-Za-z0-9_-]+$/.test(config.folderId)) throw new Error('Invalid folder ID');
const maximumParts = config.batchParts ?? 3;
if (!Number.isInteger(maximumParts) || maximumParts < 1 || maximumParts > 6) throw new Error('Invalid parts per batch');
const maximumBatches = config.maxBatches ?? 1;
if (!Number.isInteger(maximumBatches) || maximumBatches < 1 || maximumBatches > 100) throw new Error('Invalid batch count');
const quote = value => "'" + String(value).replaceAll("'", "'\\''") + "'";
const normalize = result => {
  if (result?.isError) throw new Error('Connector reported an error');
  let value = result?.structuredContent;
  while (value?.structuredContent) value = value.structuredContent;
  if (!value || typeof value !== 'object') throw new Error('Connector returned no structured metadata');
  return value;
};
async function commandJson(command) {
  let response = await tools.exec_command({cmd: command, yield_time_ms: 1000, max_output_tokens: 12000});
  let output = response.output;
  while (response.session_id) {
    response = await tools.write_stdin({session_id: response.session_id, chars: '', yield_time_ms: 1000, max_output_tokens: 12000});
    output += response.output;
  }
  if (response.exit_code !== 0) throw new Error('Local verification command failed: ' + output.slice(0, 2000));
  return JSON.parse(output);
}
async function readJson(path) {
  const code = 'import json,sys;from pathlib import Path;p=Path(sys.argv[1]);print(p.read_text(encoding="utf-8-sig") if p.exists() else "null")';
  return commandJson('python -c ' + quote(code) + ' ' + quote(path));
}
async function writeJson(path, value) {
  // JSON is a shell-quoted argv value. No credential or provider download URL is accepted here.
  const code = 'import importlib.util,json,sys;from pathlib import Path;s=importlib.util.spec_from_file_location("transfer",sys.argv[1]);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);m.atomic_json(Path(sys.argv[2]),json.loads(sys.argv[3]));print("true")';
  return commandJson('python -c ' + quote(code) + ' ' + quote(config.helper) + ' ' + quote(path) + ' ' + quote(JSON.stringify(value)));
}
const common = ['--checkpoint', config.checkpoint, '--stage-dir', config.stageDir, '--journal', config.journal, '--folder-id', config.folderId];
async function helper(action, plan) {
  if (plan === undefined) {
    return commandJson(['python', config.helper, action, ...common, ...(action === 'stage' ? ['--max-parts', String(maximumParts)] : [])].map(quote).join(' '));
  }
  const code = 'import importlib.util,json,sys;from pathlib import Path;s=importlib.util.spec_from_file_location("transfer",sys.argv[1]);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);r=m.record(json.loads(sys.argv[2]),Path(sys.argv[3]),Path(sys.argv[4]),Path(sys.argv[5]),sys.argv[6]);print(json.dumps(r))';
  return commandJson('python -c ' + quote(code) + ' ' + [config.helper, JSON.stringify(plan), config.checkpoint, config.stageDir, config.journal, config.folderId].map(quote).join(' '));
}
async function listing() {
  const found = new Map();
  let token;
  const seenTokens = new Set();
  do {
    const args = {url: 'https://drive.google.com/drive/folders/' + config.folderId, page_size: 100};
    if (token) args.page_token = token;
    const page = normalize(await tools.mcp__codex_apps__google_drive_list_folder_page(args));
    if (!Array.isArray(page.files)) throw new Error('Folder listing has no files array');
    for (const file of page.files) {
      if (typeof file.title !== 'string' || typeof file.id !== 'string') throw new Error('Invalid file listing record');
      const same = found.get(file.title) ?? [];
      same.push(file);
      found.set(file.title, same);
    }
    token = page.next_page_token;
    if (token) {
      if (seenTokens.has(token)) throw new Error('Repeated folder page token');
      seenTokens.add(token);
    }
  } while (token);
  return found;
}
const checkpoint = await readJson(config.checkpoint);
if (!checkpoint || checkpoint.schemaVersion !== 1) throw new Error('Missing verified checkpoint');
const identity = {schemaVersion: 1, sourceCommit: checkpoint.sourceCommit, payloadSha256: checkpoint.payload.sha256, folderId: config.folderId};
let inflight = await readJson(config.inflight);
if (!inflight) inflight = {...identity, files: {}};
for (const [key, value] of Object.entries(identity)) {
  if (inflight[key] !== value) throw new Error('Inflight state belongs to another delivery');
}
if (!inflight.files || typeof inflight.files !== 'object') throw new Error('Invalid inflight state');
let writes = Promise.resolve();
function saveInflight() {
  inflight.updatedAt = new Date().toISOString();
  const snapshot = JSON.parse(JSON.stringify(inflight));
  writes = writes.then(() => writeJson(config.inflight, snapshot));
  return writes;
}
const remoteNames = await listing();
const existingJournal = await readJson(config.journal);
for (const [name, receipt] of Object.entries(existingJournal?.uploads ?? {})) {
  const matches = remoteNames.get(name) ?? [];
  if (matches.length !== 1 || matches[0].id !== receipt.fileId) throw new Error('Journal/file inventory mismatch: ' + name);
  if (inflight.files[name]) delete inflight.files[name];
}
await saveInflight();
let last = null;
for (let batch = 0; batch < maximumBatches; batch++) {
  const staged = await helper('stage');
  last = {uploadedParts: staged.uploadedParts, totalParts: staged.totalParts, complete: staged.complete};
  if (staged.complete) break;
  if (!Array.isArray(staged.files) || staged.files.length < 1 || staged.files.length > maximumParts || staged.stagedBytes > maximumParts * 96000000 || staged.files.some(file => !Number.isInteger(file.size) || file.size < 1 || file.size > 96000000)) throw new Error('Invalid staging batch');
  const entries = staged.files;
  for (const file of entries) {
    const matches = remoteNames.get(file.name) ?? [];
    if (matches.length > 1) throw new Error('Duplicate Drive filename; no upload attempted: ' + file.name);
    const prior = inflight.files[file.name];
    if (prior && (prior.sha256 !== file.sha256 || prior.size !== file.size)) throw new Error('Inflight payload changed');
    if (prior?.fileId && matches.length === 1 && prior.fileId !== matches[0].id) throw new Error('Inflight Drive ID differs from listing');
    if (prior && !matches.length) {
      // A separate retry may set this only after a later exact-name inventory has also found nothing.
      if (!config.retryAbsentInflight) throw new Error('Uncertain earlier upload is absent from this listing; inspect the exact name again before retrying: ' + file.name);
    }
    inflight.files[file.name] = {...prior, name: file.name, path: file.path, size: file.size, sha256: file.sha256, md5: file.md5,
      phase: matches.length ? 'recovering-existing-file' : 'prepared', fileId: matches.length ? matches[0].id : null};
  }
  await saveInflight();
  notify({phase: 'uploading-batch', uploadedParts: staged.uploadedParts, totalParts: staged.totalParts, names: entries.map(x => x.name)});
  const settled = await Promise.allSettled(entries.map(async file => {
    const state = inflight.files[file.name];
    try {
      let id = state.fileId;
      if (!id) {
        state.phase = 'submitting';
        state.submittedAt = new Date().toISOString();
        await saveInflight();
        const created = normalize(await tools.mcp__codex_apps__google_drive_upload_file({file_uri: file.path, file_name: file.name, mime_type: 'application/octet-stream', parent_folder_id: config.folderId}));
        id = created.id ?? created.file_id ?? created.fileId ?? created.file?.id;
        if (!id && typeof created.url === 'string') id = created.url.match(/\/file\/d\/([A-Za-z0-9_-]+)/)?.[1];
        if (typeof id !== 'string' || !/^[A-Za-z0-9_-]+$/.test(id)) throw new Error('Upload returned no usable file ID');
        state.fileId = id;
        state.phase = 'created';
        await saveInflight();
      }
      const metadata = normalize(await tools.mcp__codex_apps__google_drive_get_file_metadata({fileId: id, fields: 'id,name,size,parents,md5Checksum,sha256Checksum,webViewLink,shared'}));
      if (metadata.id !== id || metadata.title !== file.name || Number(metadata.size) !== file.size || metadata.sha256_checksum !== file.sha256 || metadata.shared !== false || !metadata.parent_ids?.includes(config.folderId) || (metadata.md5_checksum && metadata.md5_checksum !== file.md5)) throw new Error('Remote checksum, parent or privacy mismatch');
      const receipt = {name: file.name, file_id: id, title: metadata.title, size: metadata.size, parent_ids: metadata.parent_ids,
        sha256_checksum: metadata.sha256_checksum, md5_checksum: metadata.md5_checksum, shared: metadata.shared};
      state.phase = 'verified';
      state.receipt = receipt;
      await saveInflight();
      return receipt;
    } catch (error) {
      state.phase = state.fileId ? 'needs-metadata-recheck' : 'uncertain-upload';
      state.lastFailureAt = new Date().toISOString();
      // Do not persist connector errors, which could contain provider URLs.
      await saveInflight();
      throw new Error('Upload or verification requires reconciliation: ' + file.name);
    }
  }));
  const successes = settled.filter(x => x.status === 'fulfilled').map(x => x.value);
  const failures = settled.map((x, i) => x.status === 'rejected' ? entries[i].name : null).filter(Boolean);
  if (successes.length) {
    last = await helper('record', {schemaVersion: 1, uploads: successes});
    for (const receipt of successes) {
      remoteNames.set(receipt.name, [{id: receipt.file_id, title: receipt.name}]);
      delete inflight.files[receipt.name];
    }
    await saveInflight();
    notify({phase: 'committed-batch', uploadedParts: last.uploadedParts, totalParts: last.totalParts, complete: last.complete});
  }
  if (failures.length) return {complete: false, ...last, reconciliationRequired: failures};
  if (last.complete) break;
}
return {complete: Boolean(last?.complete), uploadedParts: last?.uploadedParts, totalParts: last?.totalParts,
  remainingParts: (last?.totalParts ?? 0) - (last?.uploadedParts ?? 0), inflightCount: Object.keys(inflight.files).length};
