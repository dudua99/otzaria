const { chromium } = require('playwright');
(async () => { const b = await chromium.launch(); const p = await b.newPage();
 await p.goto('file:///tmp/w/pdf/gen.html'); await p.pdf({ path: '/tmp/w/pdf/בראשית.pdf', format: 'A4', outline: true, tagged: true });
 await b.close(); })();
