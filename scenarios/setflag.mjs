const ws = new WebSocket(process.argv[2]);
ws.onopen = () => ws.send(JSON.stringify({jsonrpc:'2.0',id:'1',method:'setFlag',params:{name:'profiler',value:'true'}}));
ws.onmessage = (m) => { console.log(m.data); ws.close(); };
