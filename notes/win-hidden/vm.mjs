// node vm.mjs <stdout file> <focus|app|ext name> [json args]
import fs from 'fs';
const [file, what, arg] = process.argv.slice(2);
const m = fs.readFileSync(file, 'utf8').match(/http:\/\/127\.0\.0\.1:\d+\/[^\s]*/);
if (!m) { console.log('NO VM URI'); process.exit(2); }
const ws = new WebSocket(m[0].replace('http', 'ws').replace(/\/?$/, '/') + 'ws');
let id = 0; const wait = {};
const call = (method, params = {}) => new Promise((r) => { wait[++id] = r; ws.send(JSON.stringify({ jsonrpc: '2.0', id, method, params })); });
ws.onmessage = (e) => { const d = JSON.parse(e.data); if (wait[d.id]) { wait[d.id](d); delete wait[d.id]; } };
ws.onerror = (e) => { console.log('WS ERROR', e.message); process.exit(3); };
ws.onopen = async () => {
  const vm = (await call('getVM')).result; let iso;
  for (const i of vm.isolates) { const s = (await call('getIsolate', { isolateId: i.id })).result; if (s.extensionRPCs?.some((x) => x.startsWith('ext.flutter'))) { iso = s; break; } }
  const ext = { focus: 'ext.flutter.debugDumpFocusTree', app: 'ext.flutter.debugDumpApp', sem: 'ext.flutter.debugDumpSemanticsTreeInTraversalOrder' }[what] ?? what;
  const r = await call(ext, { isolateId: iso.id, ...(arg ? JSON.parse(arg) : {}) });
  const t = r.result?.data ?? JSON.stringify(r);
  if (what === 'focus') { const L = t.split('\n'); console.log(L.filter((l) => /PRIMARY FOCUS|primaryFocus|IN FOCUS PATH/.test(l)).slice(-5).map((l) => l.replace(/^[\s│├└─]+/, '').slice(0, 170)).join('\n    ')); }
  else console.log(t);
  process.exit(0);
};
