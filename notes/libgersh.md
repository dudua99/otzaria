# libgersh — root fix in the library for ״ (gershayim) versus " (quote), requested by Y-PLONI on #8020 (22.12 20:10Z)
"אישרתי, אבל זו שוב ושוב אותה בעיה: בעיית שורש בספרייה... אולי צריך לתקן את הגנרטור עצמו (SeforimLibrary): טלאי אחד שם ייתר את כל הטלאים פה. שים לב שהטיפול לא יישבר בגנרטור". App patches so far: #8020 (#7962), #8069 (#7834) and earlier ones.
Do (repo Otzaria/SeforimLibrary, PUBLIC code only; do not use or copy anything from private repos):
1. Count on the released v44 DB: category titles, book titles, authors, topics, TOC titles, acronyms with ״ ׳ versus " ' ; list categories/books that appear in both spellings, and names that the app compares by string.
2. Find where each spelling comes from (Sefaria import / other sources / overrides / hard coded lists in the generator that match by title and would BREAK when the spelling changes: priority lists, commentator defaults, category order, merges, links, page-shape lists).
3. Propose ONE normalisation point and show with a real or partial generation that nothing keyed by title breaks. Consider the app side: stored user settings, bookmarks, index keys (filePath/id), personal notes keyed by title: what happens to users who upgrade.
4. If safe: minimal patch + tests as a branch/patch file in the result. If not: a plan with numbers. Result prbody/libgersh-fix. No PR, no comments.
