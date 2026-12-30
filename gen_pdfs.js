const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch();
  const p = await b.newPage();
  for (const [name, pages] of [['a', 120], ['b', 60]]) {
    let html = '<html dir="rtl"><body style="font-size:18pt">';
    for (let i = 1; i <= pages; i++) {
      html += `<div style="page-break-after:always"><h1>עמוד ${i} ${name}</h1>`;
      for (let j = 0; j < 25; j++) html += `<p>בראשית ברא אלהים את השמים ואת הארץ והארץ היתה תהו ובהו וחשך על פני תהום ${i}-${j}</p>`;
      html += '</div>';
    }
    await p.setContent(html + '</body></html>');
    await p.pdf({ path: `/tmp/w/pdf/test_${name}.pdf`, format: 'A4' });
  }
  await b.close();
})();
