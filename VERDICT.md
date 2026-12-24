SCOUT DONE
p24-search: חיפוש שיפור מדיד במסך תוצאות החיפוש (lib/search, צד UI/bloc). לא נוצר ענף ולא נדחף קוד. מועמד אחד נמדד: הוא נותן מספר גדול, אבל הדרך היחידה להשיג אותו היא מטמון של ווידג'טים. למטמון כזה יש לפחות 5 קלטים שיכולים להתיישן, והוא יושב בקובץ של #8046 (mmichaelush). לכן לא מומש.
בסיס: upstream/dev ‏ce68e5272. Flutter 3.50.1, ‏Linux, widget test (debug). המדידה: probe_stream_test.dart בענף הזה.

## הפעולה שנמדדה
חיפוש שמחזיר 1,000 תוצאות. ה-bloc מזרים אותן ב-20 מנות של 50 (chunkSize: 50 ב-search_bloc.dart:425), כמו בפועל: UnmodifiableListView על רשימה שגדלה, ואחר כך List.of סופי. התצוגה: TantivySearchResults בגובה 900. סופרים בנייה של כל ווידג'ט (debugOnRebuildDirtyWidget) מתחילת החיפוש ועד הפריים האחרון. סך הכול 22 פריימים.

## מועמדים
| # | מה | נמדד | dev | אחרי (חסם עליון) | החלטה |
|---|---|---|---|---|---|
| 1 | כרטיסים גלויים שלא השתנו נבנים מחדש בכל מנה. SuperSliverList.builder מקבל delegate חדש, ו-shouldRebuild של SliverChildBuilderDelegate תמיד true. כל כרטיס (BlocBuilder<SettingsBloc> + ~70 רכיבים) נבנה מחדש, אף שרק נוספו תוצאות בסוף. | בניות ווידג'טים בכל ההזרמה; זמן קיר של הבדיקה (debug) | ‏10,515 בניות (3/3 ריצות זהות). מתוכן 126 כרטיסים, בערך 84%. 850 / 857 ms | ‏1,965 בניות (‎-81%). ‏518 / 546 / 503 ms (חציון 518, ‎-39%) | **נדחה.** החסם העליון נמדד עם Expando<Widget> לפי SearchResult שמתרוקן בכל State.build. זו פריצה למדידה בלבד, לא קוד שאפשר להגיש. כדי שהמטמון יהיה נכון, צריך לבטל אותו גם כשמשתנים: externalSearchStatus (תגית "אוצריא" על כל כרטיס, ValueListenableBuilder מעל הרשימה), searchQuery/negativeQuery ו-effectiveOptions (נלכדים ב-onOpen ומשפיעים על ההדגשה בספר שנפתח), index (נלכד ב-_togglePreview), paintTrace (כרטיס 0), ו-showPreviewPane. זה מטמון עם חמישה מפתחות ביטול לפחות, בניגוד ל-QA.md סעיף 8 ול-round24 ("Prefer deleting work over caching it"). בנוסף, הקטע יושב ב-_buildEngineListSliver, ו-#8046 משנה שם את שורה 1367. |
| 2 | _warnForStaleResults עובר על כל התוצאות בכל מנה (O(n) למנה, O(n²) בסך הכול) | מעברים | ‏10,500 איטרציות זולות ל-1,000 תוצאות. resolveBookForIndexedPath נשמר במטמון לפי ספרייה (search_bloc.dart:1575) | — | נדחה: מיקרו-שניות. |
| 3 | העתקת הרשימה בכל מנה ב-bloc | העתקות | אין. ‏UnmodifiableListView(take) הוא O(1). ‏List.of רק בסוף (aae778b67) | — | כבר טופל. |
| 4 | snippet/HTML לשורות שלא גלויות | חישובים | נבנה רק ב-itemBuilder, עם מטמון של 300 (_snippetCache) | — | כבר טופל. |

## להמשך (למתחזקים / אחרי #8046)
- הדרך בלי מטמון היא רשימה שה-delegate שלה לא מתחלף כשרק נוספות תוצאות. למשל childCount מ-ValueListenable, ועדכון layout בלבד. זה שינוי בתשתית ה-sliver של המסך, אחרי ש-#8046 ימוזג. בזמן ההזרמה הוא חוסך עד 81% מהבניות. בכל מנה זה בערך 6 כרטיסים גלויים, כלומר כמה מילי-שניות למנה במכונה רגילה. המשתמש מרגיש את זה רק במכונה חלשה, בזמן ההזרמה.

## שחזור
העתק את probe_stream_test.dart ל-test/search/ והרץ `flutter test test/search/probe_stream_test.dart`. השורה PROBE מודפסת. הבדיקה נתקעת אחר כך ב-teardown, ולכן מריצים עם timeout 300. לחסם העליון: מוסיפים ב-TantivySearchResultsState שדה `Expando<Widget> _probeCards`, מאפסים אותו בראש build(), ובתוך itemBuilder מחזירים `_probeCards[result]` אם קיים, ושומרים בו את ה-card.
