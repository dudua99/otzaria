'use strict';

// הבהרה בראש החנות: התוספים אינם חלק רשמי מאוצריא (Otzaria/otzaria#7673).
const assert = require('node:assert/strict');
const { before, after, test } = require('node:test');
const { startBrowser, openStore } = require('./fixture.cjs');

let runtime;
before(async () => { runtime = await startBrowser(); });
after(async () => { if (runtime) await runtime.close(); });

const HEBREW = [
  'לתשומת ליבכם!',
  'התוספים מפותחים על ידי מפתחים עצמאיים ואינם חלק רשמי מתוכנת אוצריא.',
  'התקנה מרובה של תוספים עלולה להכביד על התוכנה, ליצור התנגשויות בין תוספים ולפגוע בחוויית השימוש.',
  'מומלץ להתקין רק תוספים הנחוצים לכם ולהסיר תוספים שאינם בשימוש.',
  'בכל תקלה הנובעת מתוסף, יש לפנות למפתח התוסף. התקנת התוספים והשימוש בהם הם באחריות המשתמש.',
];

const disclaimerLines = page => page.locator('#store-disclaimer strong, #store-disclaimer p').allTextContents();

test('the disclaimer is shown verbatim above the list and on a plugin page', { timeout: 20000 }, async () => {
  const store = await openStore(runtime);
  try {
    await store.ready();
    const disclaimer = store.page.locator('#store-disclaimer');
    assert.ok(await disclaimer.isVisible());
    assert.equal(await disclaimer.getAttribute('role'), 'note');
    assert.deepEqual(await disclaimerLines(store.page), HEBREW);

    await store.page.locator('.cat-chip[data-key="all"]').click();
    await store.page.locator('#grid .card-link').first().click();
    await store.page.locator('#detail-page:not(.hidden) .detail-install-btn').waitFor();
    assert.ok(await disclaimer.isVisible());
  } finally { await store.close(); }
});

test('the disclaimer follows a live language change', { timeout: 20000 }, async () => {
  const store = await openStore(runtime);
  try {
    await store.ready();
    await store.page.evaluate(() => window.dispatchEvent(new CustomEvent('settings.changed', {
      detail: { key: 'key-settings-language', newValue: 'en' },
    })));
    const lines = await disclaimerLines(store.page);
    assert.equal(lines[0], 'Please note!');
    assert.equal(lines.length, 5);
    for (const line of lines) assert.doesNotMatch(line, /[\u0590-\u05FF]/);
  } finally { await store.close(); }
});
