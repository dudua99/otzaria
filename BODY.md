# 7963b — לא שוחזר גם עם הצעדים שקדמו (דוח בדיקה, לא PR)

ראו VERDICT.md. הלוגים המלאים של הריצות (`[SHOTS]` log):

## run_a
```
phase=dev scen=a root=/root/.local/share/otzaria prefsEnabled=true prefRev=1
+15892ms [pre:ברכות ב.] opened dialog=1 field="" sel=TextSelection.collapsed(offset: 0, affinity: TextAffinity.downstream, isDirectional: false) state=FindRefInitial staleOrder=false prefRev=1
+15900ms [pre:ברכות ב.] UI rows at open: 497:איתור מקור מדויק | 528:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:דוגמאות | 595:משלי פרק ג | 595:בראשית פרק א
+16086ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+16715ms [pre:ברכות ב.] state FindRefLoading
+17822ms typed "ברכות ב." paste=false
+18347ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+19028ms [pre:ברכות ב.] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+25301ms [pre:ברכות ב.] click "משנה ברכות פרק ב"
+29433ms [pre:ברכות ב.] after click dialog=0 tabs=[משנה ברכות] prefRev=2
+29492ms [ב] no line found
+30170ms [pre:ברכות ב.] state FindRefLoading
+30289ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+31105ms [main] opened dialog=1 field="ברכות ב." sel=TextSelection(baseOffset: 0, extentOffset: 8, isDirectional: false) state=Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב] staleOrd
+31112ms [main] UI rows at open: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+31483ms [main-before-typing] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+34565ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+36896ms typed "משנה ברורה א" paste=false
+36990ms [main] UI rows: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:ברכות ב.
+36995ms [pre:ברכות ב.] state FindRefLoading
+37388ms [main] UI rows: 
+37427ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
+37879ms [main] UI rows: 367:משנה ברורה סימן א | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן ב סעיף א | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ג סעיף א
+52749ms final Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
finished
```

## run_a2
```
phase=dev scen=a root=/root/.local/share/otzaria prefsEnabled=true prefRev=1
+16868ms [pre:ברכות ב.] opened dialog=1 field="" sel=TextSelection.collapsed(offset: 0, affinity: TextAffinity.downstream, isDirectional: false) state=FindRefInitial staleOrder=false prefRev=1
+16896ms [pre:ברכות ב.] UI rows at open: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:משנה ברורה סימן ג | 602:משנה ברורה סימן ב
+17093ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+18641ms typed "ברכות ב." paste=false
+18792ms [pre:ברכות ב.] UI rows: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:משנה ברורה סימן ג | 602:משנה ברורה סימן ב
+18954ms [pre:ברכות ב.] state FindRefLoading
+19499ms [pre:ברכות ב.] UI rows: 
+19568ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+20339ms [pre:ברכות ב.] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+26821ms [pre:ברכות ב.] click "משנה ברכות פרק ב"
+30971ms [pre:ברכות ב.] after click dialog=0 tabs=[משנה ברכות] prefRev=2
+48661ms [ב] no line found; richtexts=39 texts=[משנה ברכות, ספרייה, איתור, עיון, חיפוש, כלים, הרחבות, הגדרות, משנה ברכות, , פרק ב]
+49255ms [pre:ברכות ב.] state FindRefLoading
+49324ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+50367ms [main] opened dialog=1 field="ברכות ב." sel=TextSelection(baseOffset: 0, extentOffset: 8, isDirectional: false) state=Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב] staleOrd
+50375ms [main] UI rows at open: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+50631ms [main-before-typing] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+54116ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+56428ms typed "משנה ברורה א" paste=false
+56574ms [main] UI rows: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:ברכות ב. | 602:משנה ברורה סימן ג
+56639ms [pre:ברכות ב.] state FindRefLoading
+56944ms [main] UI rows: 
+56994ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
+57401ms [main] UI rows: 367:משנה ברורה סימן א | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן ב סעיף א | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ג סעיף א
+71855ms final Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
finished
```

## run_b
```
phase=dev scen=b root=/root/.local/share/otzaria prefsEnabled=true prefRev=1
+16692ms [pre:ברכות ב.] opened dialog=1 field="" sel=TextSelection.collapsed(offset: 0, affinity: TextAffinity.downstream, isDirectional: false) state=FindRefInitial staleOrder=false prefRev=1
+16698ms [pre:ברכות ב.] UI rows at open: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:ברכות ב.
+16926ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+17928ms [pre:ברכות ב.] state FindRefLoading
+18723ms typed "ברכות ב." paste=false
+19222ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+19774ms [pre:ברכות ב.] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+26167ms [pre:ברכות ב.] click "משנה ברכות פרק ב"
+30267ms [pre:ברכות ב.] after click dialog=0 tabs=[משנה ברכות] prefRev=2
+30278ms [ב] no line found; richtexts=39 texts=[משנה ברכות, ספרייה, איתור, עיון, חיפוש, כלים, הרחבות, הגדרות, משנה ברכות, , פרק ב]
+30806ms [pre:ברכות ב.] state FindRefLoading
+30872ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+31827ms [main] opened dialog=1 field="ברכות ב." sel=TextSelection(baseOffset: 0, extentOffset: 8, isDirectional: false) state=Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב] staleOrd
+31831ms [main] UI rows at open: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+32046ms [main-before-typing] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+35720ms typed "משנה ברורה א" paste=true
+35853ms [main] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+35896ms [pre:ברכות ב.] state FindRefLoading
+36333ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
+36662ms [main] UI rows: 367:משנה ברורה סימן א | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן ב סעיף א | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ג סעיף א
+52350ms final Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
finished
```

## run_c
```
phase=dev scen=c root=/root/.local/share/otzaria prefsEnabled=true prefRev=1
+16511ms [pre:ברכות ב.] opened dialog=1 field="" sel=TextSelection.collapsed(offset: 0, affinity: TextAffinity.downstream, isDirectional: false) state=FindRefInitial staleOrder=false prefRev=1
+16520ms [pre:ברכות ב.] UI rows at open: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:ברכות ב.
+16774ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+18439ms typed "ברכות ב." paste=false
+18596ms [pre:ברכות ב.] UI rows: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:ברכות ב.
+18707ms [pre:ברכות ב.] state FindRefLoading
+19280ms [pre:ברכות ב.] UI rows: 
+19440ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+20077ms [pre:ברכות ב.] UI rows: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+26783ms [pre:ברכות ב.] click "משנה ברכות פרק ב"
+30855ms [pre:ברכות ב.] after click dialog=0 tabs=[משנה ברכות] prefRev=2
+31550ms [pre:ברכות ב.] state FindRefLoading
+31672ms [pre:ברכות ב.] state Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב]
+32561ms [pre:שבת ב.] opened dialog=1 field="ברכות ב." sel=TextSelection(baseOffset: 0, extentOffset: 8, isDirectional: false) state=Success(n=20, q="ברכות ב.", ext=false/0) top=[משנה ברכות פרק ב, ברכות דף ב., תלמוד ירושלמי ברכות פרק ב הלכה א, תלמוד ירושלמי ברכות מאימתי דף ב., תוספתא ברכות פרק ב
+32568ms [pre:שבת ב.] UI rows at open: 361:משנה ברכות פרק ב | 384:משנה, סדר זרעים | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:ברכות דף ב. | 475:תלמוד בבלי, סדר זרעים
+32810ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+34004ms [pre:ברכות ב.] state FindRefLoading
+34163ms typed "שבת ב." paste=false
+34438ms [pre:ברכות ב.] state Success(n=25, q="שבת ב.", ext=false/0) top=[משנה שבת פרק ב, שבת דף ב., תלמוד ירושלמי שבת פרק ב הלכה א, תלמוד ירושלמי שבת יציאות השבת דף ב., תוספתא שבת פרק ב]
+34918ms [pre:שבת ב.] UI rows: 361:משנה שבת פרק ב | 384:משנה, סדר מועד | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:שבת דף ב. | 475:תלמוד בבלי, סדר מועד
+41609ms [pre:שבת ב.] click "משנה שבת פרק ב"
+45803ms [pre:שבת ב.] after click dialog=0 tabs=[משנה ברכות, משנה שבת] prefRev=3
+46441ms [pre:ברכות ב.] state FindRefLoading
+46514ms [pre:ברכות ב.] state Success(n=25, q="שבת ב.", ext=false/0) top=[משנה שבת פרק ב, שבת דף ב., תלמוד ירושלמי שבת פרק ב הלכה א, תלמוד ירושלמי שבת יציאות השבת דף ב., תוספתא שבת פרק ב]
+47426ms [pre:משנה ברורה סימן ב] opened dialog=1 field="שבת ב." sel=TextSelection(baseOffset: 0, extentOffset: 6, isDirectional: false) state=Success(n=25, q="שבת ב.", ext=false/0) top=[משנה שבת פרק ב, שבת דף ב., תלמוד ירושלמי שבת פרק ב הלכה א, תלמוד ירושלמי שבת יציאות השבת דף ב., תוספתא שבת פרק 
+47433ms [pre:משנה ברורה סימן ב] UI rows at open: 361:משנה שבת פרק ב | 384:משנה, סדר מועד | 400:המיקום המדויק לא נמצא – מוצג הקרוב ביותר | 452:שבת דף ב. | 475:תלמוד בבלי, סדר מועד
+47561ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+50517ms typed "משנה ברורה סימן ב" paste=false
+50638ms [pre:משנה ברורה סימן ב] UI rows: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:שבת ב. | 602:ברכות ב.
+50690ms [pre:ברכות ב.] state FindRefLoading
+51086ms [pre:משנה ברורה סימן ב] UI rows: 
+51123ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה סימן ב", ext=false/0) top=[משנה ברורה סימן ב, משנה ברורה סימן ג סעיף ב, משנה ברורה סימן ד סעיף ב, משנה ברורה סימן ו סעיף ב, משנה ברורה סימן ז סעיף ב]
+51559ms [pre:משנה ברורה סימן ב] UI rows: 367:משנה ברורה סימן ב | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן ג סעיף ב | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ד סעיף ב
+57774ms [pre:משנה ברורה סימן ב] click "משנה ברורה סימן ב"
+61917ms [pre:משנה ברורה סימן ב] after click dialog=0 tabs=[משנה ברכות, משנה שבת, משולב: משנה ברורה | ביאור הלכה] prefRev=4
+62849ms [pre:ברכות ב.] state FindRefLoading
+62939ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה סימן ב", ext=false/0) top=[משנה ברורה סימן ב, משנה ברורה סימן ג סעיף ב, משנה ברורה סימן ד סעיף ב, משנה ברורה סימן ו סעיף ב, משנה ברורה סימן ז סעיף ב]
+63711ms [pre:משנה ברורה סימן ג] opened dialog=1 field="משנה ברורה סימן ב" sel=TextSelection(baseOffset: 0, extentOffset: 17, isDirectional: false) state=Success(n=100, q="משנה ברורה סימן ב", ext=false/0) top=[משנה ברורה סימן ב, משנה ברורה סימן ג סעיף ב, משנה ברורה סימן ד סעיף ב, משנה ברורה סי�
+63719ms [pre:משנה ברורה סימן ג] UI rows at open: 367:משנה ברורה סימן ב | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן ג סעיף ב | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ד סעיף ב
+63977ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+67076ms typed "משנה ברורה סימן ג" paste=false
+67154ms [pre:משנה ברורה סימן ג] UI rows: 489:איתור מקור מדויק | 520:הקלד שם ספר ומיקום בתוכו. ראשי תיבות נתמכים,  | 563:האיתורים האחרונים | 602:משנה ברורה סימן ב | 602:שבת ב.
+67178ms [pre:ברכות ב.] state FindRefLoading
+67268ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה סימן ג", ext=false/0) top=[משנה ברורה סימן ג, משנה ברורה סימן א סעיף ג, משנה ברורה סימן ב סעיף ג, משנה ברורה סימן ג סעיף ג, משנה ברורה סימן ד סעיף ג]
+67812ms [pre:משנה ברורה סימן ג] UI rows: 367:משנה ברורה סימן ג | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן א סעיף ג | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ב סעיף ג
+75293ms [pre:משנה ברורה סימן ג] click "משנה ברורה סימן ג"
+79468ms [pre:משנה ברורה סימן ג] after click dialog=0 tabs=[משנה ברכות, משנה שבת, משולב: משנה ברורה | ביאור הלכה, משולב: משנה ברורה | ביאור הלכה] prefRev=5
+80322ms [pre:ברכות ב.] state FindRefLoading
+80402ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה סימן ג", ext=false/0) top=[משנה ברורה סימן ג, משנה ברורה סימן א סעיף ג, משנה ברורה סימן ב סעיף ג, משנה ברורה סימן ג סעיף ג, משנה ברורה סימן ד סעיף ג]
+81085ms [main] opened dialog=1 field="משנה ברורה סימן ג" sel=TextSelection(baseOffset: 0, extentOffset: 17, isDirectional: false) state=Success(n=100, q="משנה ברורה סימן ג", ext=false/0) top=[משנה ברורה סימן ג, משנה ברורה סימן א סעיף ג, משנה ברורה סימן ב סעיף ג, משנה ברורה סימן ג סעיף ג, משנה ב
+81099ms [main] UI rows at open: 367:משנה ברורה סימן ג | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן א סעיף ג | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ב סעיף ג
+81625ms [main-before-typing] UI rows: 367:משנה ברורה סימן ג | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן א סעיף ג | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ב סעיף ג
+85322ms [pre:ברכות ב.] state Success(n=0, q="", ext=false/0) top=[]
+85864ms [pre:ברכות ב.] state FindRefLoading
+87867ms typed "משנה ברורה א" paste=false
+88078ms [pre:ברכות ב.] state Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
+88551ms [main] UI rows: 367:משנה ברורה סימן א | 390:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 445:משנה ברורה סימן ב סעיף א | 468:הלכה, שולחן ערוך, מפרשים, משנה ברורה | 523:משנה ברורה סימן ג סעיף א
+106071ms final Success(n=100, q="משנה ברורה א", ext=false/0) top=[משנה ברורה סימן א, משנה ברורה סימן ב סעיף א, משנה ברורה סימן ג סעיף א, משנה ברורה סימן ד סעיף א, משנה ברורה סימן ה סעיף א]
finished
```

## Harness (מקומי בלבד, integration_test/probe_7963b_test.dart)
הרצה: `flutter test integration_test/probe_7963b_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=dev --dart-define=SCEN=a|b|c` (סביבה לפי notes/linuxshots/SHOTS.md, RUST_BACKTRACE לא מוגדר).
```dart
// Local-only helper for the #7963 screenshots (never committed).
import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:otzaria/find_ref/bloc/find_ref_bloc.dart';
import 'package:otzaria/find_ref/bloc/find_ref_state.dart';
import 'package:otzaria/find_ref/view/find_ref_dialog.dart';
import 'package:otzaria/find_ref/find_ref_preference_store.dart';
import 'package:flutter/gestures.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) throw StateError('timeout');
    await tester.pump(const Duration(milliseconds: 200));
  }
}

List<String> _texts() => <String>[
  for (final e in find.byType(Text).evaluate())
    if (((e.widget as Text).data ?? '').isNotEmpty) (e.widget as Text).data!,
];

bool _onScreen(Element e) {
  final ro = e.renderObject;
  if (ro is! RenderBox || !ro.attached || !ro.hasSize) return false;
  final r = ro.localToGlobal(Offset.zero) & ro.size;
  return r.width > 0 && r.height > 0 && r.bottom > 0 && r.top < 864 && r.right > 0 && r.left < 1536;
}

String _rect(Element e) {
  final ro = e.renderObject as RenderBox;
  final r = ro.localToGlobal(Offset.zero) & ro.size;
  return '(${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()})';
}

/// טקסט מודגש = TextSpan עם צבע רקע.
List<String> _highlighted(InlineSpan span) {
  final out = <String>[];
  span.visitChildren((s) {
    if (s is TextSpan && s.text != null && s.text!.trim().isNotEmpty &&
        (s.style?.backgroundColor != null || s.style?.background != null ||
            s.style?.fontWeight == FontWeight.bold)) {
      out.add(s.text!);
    }
    return true;
  });
  return out;
}




const _scen = String.fromEnvironment('SCEN', defaultValue: 'a');
const _charMs = int.fromEnvironment('CHAR_MS', defaultValue: 80);
late DateTime _t0;
String _ms() => '+${DateTime.now().difference(_t0).inMilliseconds}ms';

String _top(FindRefState s) => s is FindRefSuccess
    ? 'Success(n=${s.refs.length}, q="${s.query}", ext=${s.externalPending}/${s.externalRefs.length}) top=${s.refs.take(5).map((r) => r.reference).toList()}'
    : s.runtimeType.toString();

Future<void> _tapRail(WidgetTester tester, String label) async {
  Element? best;
  double bestX = -1;
  for (final e in find.text(label).evaluate()) {
    if (!_onScreen(e)) continue;
    final x = (e.renderObject as RenderBox).localToGlobal(Offset.zero).dx;
    if (x > bestX) {
      bestX = x;
      best = e;
    }
  }
  if (best == null) {
    _note('rail "$label" not found; texts=${_texts().take(80).toList()}');
  }
  final c = (best!.renderObject as RenderBox).localToGlobal(Offset.zero) +
      (best.renderObject as RenderBox).size.center(Offset.zero);
  await tester.tapAt(c - const Offset(0, 22));
}

List<(double, String, Element)> _rowItems() {
  final dlg = find.byType(FindRefDialog);
  final items = <(double, String, Element)>[];
  if (dlg.evaluate().isEmpty) return items;
  for (final e in find.descendant(of: dlg, matching: find.byType(RichText)).evaluate()) {
    if (!_onScreen(e)) continue;
    if (find.ancestor(of: find.byElementPredicate((x) => x == e), matching: find.byType(TextField)).evaluate().isNotEmpty) continue;
    final t = (e.widget as RichText).text.toPlainText().replaceAll('\n', ' ');
    if (t.trim().length < 4) continue;
    final ro = e.renderObject as RenderBox;
    final y = ro.localToGlobal(Offset.zero).dy;
    if (y < 340 || y > 700) continue;
    if (t.contains('מקורות') || t.startsWith('Enter') || t == 'סגור') continue;
    items.add((y, t.length > 45 ? t.substring(0, 45) : t, e));
  }
  items.sort((a, b) => a.$1.compareTo(b.$1));
  return items;
}

String _rows() => _rowItems().take(5).map((x) => '${x.$1.round()}:${x.$2}').join(' | ');

StreamSubscription<FindRefState>? _sub;
FindRefBloc? _bloc;

Future<FindRefBloc> _open(WidgetTester tester, String tag) async {
  await _tapRail(tester, 'איתור');
  await _pumpFor(tester, const Duration(milliseconds: 1500));
  final dlg = find.byType(FindRefDialog);
  final bloc = tester.element(dlg).read<FindRefBloc>();
  if (!identical(bloc, _bloc)) {
    await _sub?.cancel();
    _bloc = bloc;
    _sub = bloc.stream.listen((s) => _note('${_ms()} [$tag] state ${_top(s)}'));
  }
  final field = tester.widget<TextField>(find.descendant(of: dlg, matching: find.byType(TextField)).first);
  _note('${_ms()} [$tag] opened dialog=${dlg.evaluate().length} field="${field.controller?.text}" sel=${field.controller?.selection} state=${_top(bloc.state)} staleOrder=${bloc.shownOrderIsStale} prefRev=${FindRefPreferenceStore.revision}');
  _note('${_ms()} [$tag] UI rows at open: ${_rows()}');
  return bloc;
}

Future<void> _type(WidgetTester tester, String q, {bool paste = false}) async {
  for (var i = paste ? q.length : 1; i <= q.length; i++) {
    tester.testTextInput.enterText(q.substring(0, i));
    await _pumpFor(tester, const Duration(milliseconds: _charMs));
  }
  _note('${_ms()} typed "$q" paste=$paste');
}

Future<void> _sample(WidgetTester tester, String tag, {int ticks = 40}) async {
  var last = '';
  for (var i = 0; i < ticks; i++) {
    final r = _rows();
    if (r != last) {
      _note('${_ms()} [$tag] UI rows: $r');
      last = r;
    }
    await _pumpFor(tester, const Duration(milliseconds: 200));
  }
}

Future<void> _clickFirst(WidgetTester tester, String tag) async {
  final items = _rowItems();
  if (items.isEmpty) {
    _note('${_ms()} [$tag] NO ROW to click');
    return;
  }
  final ro = items.first.$3.renderObject as RenderBox;
  _note('${_ms()} [$tag] click "${items.first.$2}"');
  await tester.tapAt(ro.localToGlobal(ro.size.center(Offset.zero)));
  await _pumpFor(tester, const Duration(seconds: 4));
  _note('${_ms()} [$tag] after click dialog=${find.byType(FindRefDialog).evaluate().length} tabs=${tester.element(find.byType(App)).read<TabsBloc>().state.tabs.map((t) => t.title).toList()} prefRev=${FindRefPreferenceStore.revision}');
}

Future<void> _select(WidgetTester tester, String q) async {
  await _open(tester, 'pre:$q');
  await _type(tester, q);
  await _sample(tester, 'pre:$q', ticks: 15);
  await _clickFirst(tester, 'pre:$q');
}

Future<void> _commentaries(WidgetTester tester) async {
  // (ב) לחיצה ימנית על שורה בספר › "מפרשים על פסקה זו" › הצג הכל.
  Element? line;
  for (var w = 0; w < 30 && line == null; w++) {
  await _pumpFor(tester, const Duration(milliseconds: 500));
  for (final e in find.byType(RichText).evaluate()) {
    if (!_onScreen(e)) continue;
    final ro = e.renderObject as RenderBox;
    final p = ro.localToGlobal(Offset.zero);
    final t = (e.widget as RichText).text.toPlainText();
    if (p.dy > 150 && t.length > 40) {
      line = e;
      break;
    }
  }
  }
  if (line == null) {
    _note('${_ms()} [ב] no line found; richtexts=${find.byType(RichText).evaluate().where(_onScreen).length} texts=${_texts().take(30).toList()}');
    return;
  }
  final ro = line.renderObject as RenderBox;
  _note('${_ms()} [ב] line "${(line.widget as RichText).text.toPlainText().substring(0, 30)}" at ${ro.localToGlobal(Offset.zero)}');
  await tester.tapAt(ro.localToGlobal(ro.size.center(Offset.zero)), buttons: kSecondaryButton);
  await _pumpFor(tester, const Duration(seconds: 1));
  final sub = find.text('מפרשים על פסקה זו');
  _note('${_ms()} [ב] context menu: submenu=${sub.evaluate().length}');
  if (sub.evaluate().isEmpty) {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    return;
  }
  await tester.tap(sub.first);
  await _pumpFor(tester, const Duration(seconds: 1));
  final all = find.textContaining('הצג את כל המפרשים');
  _note('${_ms()} [ב] show-all=${all.evaluate().length}');
  if (all.evaluate().isNotEmpty) {
    await tester.tap(all.first);
  } else {
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
  }
  await _pumpFor(tester, const Duration(seconds: 3));
  _note('${_ms()} [ב] done');
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('find-ref order after preceding steps (#7963b)', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    if (const bool.fromEnvironment('CLEAR_PREFS', defaultValue: true)) FindRefPreferenceStore.clear();
    _t0 = DateTime.now();
    _note('phase=$_phase scen=$_scen root=${await AppPaths.getDataRootPath()} prefsEnabled=${FindRefPreferenceStore.isEnabled} prefRev=${FindRefPreferenceStore.revision}');
    await windowManager.setSize(const Size(1536, 864));
    await windowManager.setPosition(Offset.zero);
    await _pumpFor(tester, const Duration(milliseconds: int.fromEnvironment('START_WAIT_MS', defaultValue: 10000)));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await _pumpFor(tester, const Duration(milliseconds: 500));
    }
    tester.element(find.byType(App)).read<TabsBloc>().add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    if (_scen == 'c') {
      for (final q in ['ברכות ב.', 'שבת ב.', 'משנה ברורה סימן ב', 'משנה ברורה סימן ג']) {
        await _select(tester, q);
      }
    } else {
      await _select(tester, 'ברכות ב.');
      await _commentaries(tester);
    }
    await _open(tester, 'main');
    await _sample(tester, 'main-before-typing', ticks: 8);
    await _type(tester, 'משנה ברורה א', paste: _scen == 'b');
    await _sample(tester, 'main');
    _note('${_ms()} final ${_top(_bloc!.state)}');
    await _sub?.cancel();
    _note('finished');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
