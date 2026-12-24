// usage: node cpuprof.mjs <ws-url> <seconds-back>  -> top functions on the main isolate
const [url, back] = [process.argv[2], Number(process.argv[3] || 30)];
const ws = new WebSocket(url);
let id = 0; const pending = new Map();
const call = (method, params = {}) => new Promise((res, rej) => {
  const i = String(++id); pending.set(i, { res, rej });
  ws.send(JSON.stringify({ jsonrpc: '2.0', id: i, method, params }));
});
ws.onmessage = (m) => { const d = JSON.parse(m.data); const p = pending.get(d.id); if (p) { pending.delete(d.id); d.error ? p.rej(d.error) : p.res(d.result); } };
ws.onopen = async () => {
  try {
    const vm = await call('getVM');
    const iso = vm.isolates.find((i) => i.name === 'main') || vm.isolates[0];
    const now = (await call('getVMTimelineMicros')).timestamp;
    const s = await call('getCpuSamples', { isolateId: iso.id, timeOriginMicros: now - back * 1e6, timeExtentMicros: back * 1e6 });
    const fns = s.functions; const excl = new Map(); const incl = new Map();
    const name = (k) => { const f = fns[k].function; return (f.owner && f.owner.name ? f.owner.name + '.' : '') + f.name + ' ' + ((f.location && f.location.script && f.location.script.uri) || '').replace(/.*\/lib\//, ''); };
    for (const smp of s.samples) {
      const st = smp.stack; if (!st || !st.length) continue;
      excl.set(st[0], (excl.get(st[0]) || 0) + 1);
      for (const k of new Set(st)) incl.set(k, (incl.get(k) || 0) + 1);
    }
    const per = s.samplePeriod / 1000;
    console.log(`samples=${s.sampleCount} period=${per}ms`);
    const top = (m, n) => [...m.entries()].sort((a, b) => b[1] - a[1]).slice(0, n).map(([k, v]) => `${(v * per).toFixed(0)}ms ${name(k)}`).join('\n');
    console.log('--- inclusive (package:otzaria only)');
    console.log([...incl.entries()].filter(([k]) => /otzaria\//.test(JSON.stringify(fns[k].function.location?.script?.uri||''))).sort((a,b)=>b[1]-a[1]).slice(0,40).map(([k,v])=>`${(v*per).toFixed(0)}ms ${name(k)}`).join('\n'));
    console.log('--- exclusive');
    console.log(top(excl, 25));
  } catch (e) { console.log('ERR', JSON.stringify(e)); }
  ws.close();
};
