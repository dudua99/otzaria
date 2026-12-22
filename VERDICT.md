NOT READY
NEEDS ENGINE: stepwise compaction that does not hold the engine (begin/step(&self)/end) — prototype + measurements on wip/fix-7783d bfe9de5 (engine-7783d.patch on otzaria_search_engine e5b040a). MAINTAINER DECISION: after it is in an engine release, may the app compact an already fragmented index at startup / at the end of a run that wrote nothing (ypl 89a3260e5 kept heavy optimize out of startup)?
מחקר 7783d (המשך של PR #8059). אין PR ואין שינוי באפליקציה בתוצאה הזו.
- ב-API של מנוע 7.6.2 אין איחוד שאפשר לעצור או לחלק לשלבים. ‏`getSegmentCount()` קיים וזול (0.1–0.2ms). ‏`optimize()` מחזיק את כל המנוע (`&mut self`, נעילת הכתיבה של FRB), ולכן חיפוש שמתחיל באמצע ממתין עד סופו.
- המיזוג עצמו של tantivy רץ ב-thread נפרד, ולא צריך לחסום את הקוראים. אב-טיפוס במנוע (begin קצר בלעדי, step משותף, end קצר בלעדי) מוריד את ההמתנה של חיפוש מ-11.1s ל-336ms לכל היותר (36→8 סגמנטים, 2.24M מסמכים), באותו זמן איחוד.
- אפשרות באפליקציה בלבד (getSegmentCount() > 8 ואז optimize, בעלייה או בסוף ריצה שלא כתבה דבר): פעם אחת חיפוש ממתין עד כ-19s (מדידת 7783c-qa באינדקס אמיתי), והיא סותרת את 89a3260e5. ההמלצה: לא לבצע אותה בלי החלטה.
