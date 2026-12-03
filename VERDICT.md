NOT READY
חסם סביבה (שלב 1 ב-notes/6595r.md): אי אפשר להשיג בענן את סט הוקטורים של החיפוש החכם, ולכן אי אפשר למדוד cold/warm במסלול האמיתי.
- המודל כן נגיש: github.com/Otzaria/otzaria-semantic-search/releases/download/model-meivin-qa491-int8-v1/query.int8.onnx מחזיר 200.
- הוקטורים: שם הנכס ב-release כולל מזהה hex בן 8 תווים (בדומה לבדיקות: otzaria-vectors-0c3f95be-v30-base.manifest.json) שאי אפשר לנחש.
  הקוד מוצא אותו רק מרשימת הנכסים של ה-release (semantic_release_locator.dart, דרך api.github.com).
- כל דרכי הרישום חסומות כאן: api.github.com/repos/Otzaria/SeforimLibrary/releases/tags/... ← 403;
  github.com/Otzaria/SeforimLibrary/releases/tag/..., releases.atom, expanded_assets ← 403 (proxy);
  gh api ← "GitHub access to this repository is not enabled"; add_repo ל-Otzaria/SeforimLibrary נדחה (דורש הרשאת push).
- ניסיתי גם otzaria-release-manifest.json מה-release האחרון של האפליקציה (0.9.98.3+809): אין בו רכיבי semantic-model/semantic-vectors.
- ניחושים שנבדקו והחזירו 404: otzaria-vectors-v41-base.manifest.json ו-otzaria-vectors-v41.manifest.json
  בתגים vectors-qa491-v41-20261126162443 ו-vectors-qa491-windows-v41-20261126162443.
לא שיניתי קוד ולא ניחשתי סיבה (לפי NO GUESSING). base שנבדק: upstream/dev 0cce7d14b7c509a3c441a4fec409b5eabfc69643.
מה צריך כדי להמשיך: שם המניפסט + נכסי ה-.oxv.zst (ושמות ה-part) של release הוקטורים לספרייה v41,
במשפחה שהמדווח השתמש בה (anchor / windows / daas מה-catalog), למשל פלט של
gh api repos/Otzaria/SeforimLibrary/releases/tags/<tag> --jq '.assets[]|.name+" "+(.size|tostring)'
שמור ב-notes/6595r-assets.md; אז אפשר להוריד ישירות מ-github.com/.../releases/download ולמדוד.
כדאי גם לבדוק בדוח (הוא לפני 9b83e67ec, בלי תזמוני שלבים) איזה פרופיל מודל/וקטורים היה מותקן אצל המדווח.
