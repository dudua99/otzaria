NOT READY
MAINTAINER DECISION: בקשה של מפתח תוסף (menase-laazor) להרחבת ה-API של כפתור "המשך ב-" בתוצאות החיפוש (resultsAction), כך שיוכל להריץ את התוסף ברקע בלי לפתוח את דף התוסף — כמו פקדי מסך העיון שמעבירים לזית בלי פתיחה. אין שום תגובה של מתחזק בשרשור.
מצב בקוד (upstream/dev 6f0668b34): כפתורי resultsAction (lib/search/view/plugin_search_results_actions.dart) קוראים ל-launchPluginSearch (lib/search/view/search_dialog.dart:90), שתמיד פותח את דף התוסף (PluginPageLauncher.open, topic 'search.requested'). קיים כבר מנגנון רקע לתוספים (manifest background.entrypoint, plugin.backgroundDone) — הוא הבסיס הטבעי להרחבה.
השאלות למתחזקים: האם לאפשר זאת בכלל (תוסף שפועל ברקע מלחיצה בתוצאות); ואם כן — שדה חדש במניפסט לפריט ה-resultsAction (למשל "background": true) שמעביר את search.requested ל-background entrypoint, ואיזו גרסת API. זו הרחבת API ציבורית — צריך אישור של palmoni5/Y-PLONI.
אין PR פתוח שמכסה את זה. לא נגעתי בקוד ולא נדחף ענף.
