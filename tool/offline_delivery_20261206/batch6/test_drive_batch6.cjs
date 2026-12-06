// Every provider method below is an in-memory mock. Only tiny temp fixtures are written.
const assert = require('node:assert/strict');
const fs = require('node:fs');
const os = require('node:os');
const path = require('node:path');
const crypto = require('node:crypto');
const {exec, execFileSync} = require('node:child_process');
const {promisify} = require('node:util');
const localExec = promisify(exec);
const AsyncFunction = Object.getPrototypeOf(async function(){}).constructor;
const candidateRoot = __dirname;
const controller = new AsyncFunction('tools', 'config', 'notify', fs.readFileSync(path.join(candidateRoot, 'drive_transfer.js'), 'utf8'));
const cases = [];
function fixture(label, expectedInitialUploads) {
  const root = fs.mkdtempSync(path.join(os.tmpdir(), 'otzaria-batch6-' + label + '-'));
  const config = JSON.parse(execFileSync('python', [path.join(candidateRoot, 'make_controller_fixture.py'), root], {encoding: 'utf8'}));
  const remote = new Map();
  const counts = new Map();
  let active = 0, peak = 0, arrivals = 0, mode = 'success', metadataFailed = false;
  let barrierResolve;
  const barrier = new Promise(resolve => {barrierResolve = resolve;});
  const wrap = value => ({structuredContent: value});
  const tools = {
    async exec_command({cmd}) {
      assert(cmd.includes(root), 'Local command must target this isolated fixture');
      try {
        const result = await localExec(cmd, {timeout: 5000, maxBuffer: 1024 * 1024});
        return {exit_code: 0, output: result.stdout};
      } catch (error) {
        return {exit_code: error.code || 1, output: (error.stdout || '') + (error.stderr || '')};
      }
    },
    async mcp__codex_apps__google_drive_list_folder_page() {
      return wrap({files: [...remote.values()].map(file => ({id: file.id, title: file.title}))});
    },
    async mcp__codex_apps__google_drive_upload_file(args) {
      assert(args.file_uri.startsWith(root + path.sep));
      assert.equal(args.parent_folder_id, config.folderId);
      const name = args.file_name;
      const number = Number(name.slice(-3));
      const attempt = (counts.get(name) || 0) + 1;
      counts.set(name, attempt);
      active++; peak = Math.max(peak, active); arrivals++;
      if (arrivals === expectedInitialUploads) barrierResolve();
      await Promise.race([barrier, new Promise((_, reject) => {const timer = setTimeout(() => reject(new Error('Fixture upload barrier timed out')), 5000); timer.unref();})]);
      try {
        if (mode === 'failures' && number === 1 && attempt === 1) throw new Error('Fixture failure before remote creation');
        const bytes = fs.readFileSync(args.file_uri);
        const id = 'mock_' + number;
        assert(!remote.has(id), 'Duplicate remote creation');
        remote.set(id, {id, title: name, size: String(bytes.length), parent_ids: [config.folderId], shared: false,
          sha256_checksum: crypto.createHash('sha256').update(bytes).digest('hex'), md5_checksum: crypto.createHash('md5').update(bytes).digest('hex')});
        if (mode === 'failures' && number === 0 && attempt === 1) return {isError: true};
        return wrap({id});
      } finally {active--;}
    },
    async mcp__codex_apps__google_drive_get_file_metadata({fileId}) {
      if (mode === 'failures' && fileId === 'mock_2' && !metadataFailed) {
        metadataFailed = true;
        throw new Error('Fixture metadata response interruption');
      }
      assert(remote.has(fileId));
      return wrap(remote.get(fileId));
    }
  };
  return {root, config, tools, remote, counts, setMode(value) {mode = value;}, get peak() {return peak;},
    run(overrides = {}) {return controller(tools, {...config, ...overrides}, () => {});},
    read(name) {return JSON.parse(fs.readFileSync(path.join(root, name), 'utf8'));},
    cleanup() {fs.rmSync(root, {recursive: true, force: true});}};
}
async function test(name, callback) {
  await callback(); cases.push(name); console.log('PASS ' + name);
}
(async () => {
  await test('six concurrent mocked uploads preserve exact receipts and cleanup', async () => {
    const f = fixture('success', 6);
    try {
      const result = await f.run();
      assert.equal(result.complete, true); assert.equal(result.uploadedParts, 6); assert.equal(f.peak, 6);
      assert.equal(Object.keys(f.read('journal.json').uploads).length, 6);
      assert.deepEqual(f.read('inflight.json').files, {});
      assert.deepEqual(fs.readdirSync(f.config.stageDir), []);
      assert([...f.counts.values()].every(count => count === 1));
      const again = await f.run();
      assert.equal(again.complete, true); assert.equal(f.remote.size, 6);
      assert([...f.counts.values()].every(count => count === 1));
    } finally {f.cleanup();}
  });
  await test('default remains three files with no opt-in', async () => {
    const f = fixture('default', 3);
    try {
      const result = await f.run({batchParts: undefined});
      assert.equal(result.uploadedParts, 3); assert.equal(result.complete, false); assert.equal(f.peak, 3);
    } finally {f.cleanup();}
  });
  await test('partial failure and ambiguous response recover without duplicate accepted uploads', async () => {
    const f = fixture('recovery', 6);
    try {
      f.setMode('failures');
      const first = await f.run();
      assert.equal(first.uploadedParts, 3); assert.equal(first.reconciliationRequired.length, 3);
      assert.equal(Object.keys(f.read('journal.json').uploads).length, 3);
      assert.equal(Object.keys(f.read('inflight.json').files).length, 3);
      assert.equal(fs.readdirSync(f.config.stageDir).length, 3);
      assert.equal(f.remote.size, 5);
      // A second exact-name inventory still cannot silently retry an uncertain absent upload.
      await assert.rejects(f.run(), /Uncertain earlier upload is absent/);
      assert([...f.counts.values()].every(count => count === 1));
      const recovered = await f.run({retryAbsentInflight: true});
      assert.equal(recovered.complete, true); assert.equal(recovered.uploadedParts, 6);
      assert.equal(f.remote.size, 6);
      assert.equal(f.counts.get('Full-Fixture.zip.part-000'), 1); // Accepted upload with lost response.
      assert.equal(f.counts.get('Full-Fixture.zip.part-002'), 1); // Metadata retry only.
      assert.equal(f.counts.get('Full-Fixture.zip.part-001'), 2); // Absent file, explicitly retried.
      assert.deepEqual(f.read('inflight.json').files, {});
      assert.deepEqual(fs.readdirSync(f.config.stageDir), []);
    } finally {f.cleanup();}
  });
  await test('seven files rejected before any local or provider call', async () => {
    let called = false;
    const forbidden = new Proxy({}, {get() {called = true; throw new Error('Unexpected call');}});
    await assert.rejects(controller(forbidden, {helper:'fixture',checkpoint:'fixture',stageDir:'fixture',journal:'fixture',inflight:'fixture',folderId:'fixture',batchParts:7}, () => {}), /Invalid parts per batch/);
    assert.equal(called, false);
  });
  console.log(JSON.stringify({passed: cases.length, cases, networkCalls: 0, liveFilesModified: 0}));
})().catch(error => {console.error(error);process.exitCode = 1;});
