## QA של fresh0101c

| # | ענף הבדיקה | על dev 1c6c0fe91 | מקום | PR פתוח |
|---|---|---|---|---|
| 1 | wip/freshc-1 646b9ba0f | ‎+11 -2 (שתי החדשות נכשלות) | toc_filter.dart (‏#8344, ‏ce59b47fa) | ‏#8627 מכסה לפי קריאת הקוד (fallback כשאין התאמה אחרת) |
| 2 | wip/freshc-2 9fbc8a9f3 | ‎+3 -1 | pdf_outlines_screen.dart `_ensureParentsOpen`: הדילוג רק כש-path.length == 2 | אין |

הערה לסעיף 2: בשלוש רמות, הפתיחה מחדש קיימת גם לפני 4741b033e, שבו התנאי היה `path.length < 3`. זה חוסר בכיסוי של #8254, ולא שבירה שנוצרה ב-commit.
<!-- SUITE -->
