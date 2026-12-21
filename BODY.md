# 7976b — קטע מפרש שמקושר לכמה פסקאות מוצג כמה פעמים (סעיף 2 ב-#7976)

**כבר תוקן ב-dev:** a6333a916 (PR #6697, Fixes #6693), מוזג ב-6.12.2026. התיקון לא נכלל באף גרסה 0.9.98.x, והמדווח השתמש ב-0.9.98+99803 עם ספרייה 42.

## מסלול הקוד (dev 96f094866)
`CommentaryListBase._currentIndexes` (בלי בחירה = `visibleIndices`) → `_getCachedLinks` → `getCommentaryLinksForLines` → `getLinksforIndexs`. שם `seenTargets.add(link.contentIdentityKey)` מחזיר כל יעד (`path2:index2:index2End:source:category:bookId`) פעם אחת, במקום של המופע הראשון.

## אימות מול הספרייה (v44)
- תוספות על שבת: 276 שורות יעד מקושרות מכמה פסקאות, ובכולן טווח היעד זהה. לכן כולן מאוחדות.
- רש"י על שבת: אין אף יעד שמקושר מכמה פסקאות.

## בדיקות
- `flutter test test/models/links_test.dart test/text_book/utils/link_processing_test.dart` על dev: +75, כולן עברו. כולל 'אותו קטע מפרש משתי שורות מקור מוחזר פעם אחת'.

<!-- SUITE -->
