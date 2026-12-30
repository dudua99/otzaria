READY
ענף: perf/join-3012 @ f39c6a127, מעל upstream/dev bcaafd11b, 3 קומיטים (נשמרו, בלי squash): 81eb7432c בדיקה, 5bc5b7b1e שינוי, f39c6a127 פישוט ה-QA.
כותרת PR: ביצועים 29-30.12: חלונית הספרייה לא בונה מחדש את התוצאות באות נוספת
מקור: perf/new-2912c @ ac06b6068 (perf29-new, READY + QA READY), cherry-pick נקי על dev החדש.
מה נבדק לצירוף: perf30-first2, perf30-shape, perf30-weak, perf30-mem, perf29-idle, readerlinks30, topbar30: בלי קוד. perf29-find: 5%, לא נלקח. perf/new-2912-after8419 נשאר בחוץ (#8419 עדיין פתוח).
לא בתחום השורה ולכן לא צירפתי (להחלטת המתאם): perf/startup-index-check-load-search @ f02430c68 (load-search, 27.12, READY+QA, "held for the next small startup PR"). מעל dev 5d32e38bf, שורה אחת ב-hidden_library_selection.dart.
בדיקות: הבדיקה החדשה נכשלת על dev (46) ועוברת בענף (0). test/library + מייבאי library_panel (64 קבצים, -j 1): ענף 942 עוברות, dev 941 (בלי הבדיקה החדשה), 0 כישלונות. analyze ו-format נקיים.
התנגשויות: merge-tree מול 81 PRים פתוחים (כולל #8513 החדש) ומול refactor/split-join-2912 @ 18507b5e1: אין התנגשות חדשה.
אין שינוי חזותי. TABLE.tsv: שורה לכל קומיט.
