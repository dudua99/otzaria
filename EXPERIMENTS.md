# ניסויים (19.12, ‏Linux, ‏Python 3 sqlite3, ‏Dart 3.10.4)

## 1. החלפת מסד WAL כשחיבור אחר פתוח
```python
import sqlite3, os
a = sqlite3.connect('t.db'); a.execute('PRAGMA journal_mode=WAL'); a.execute('create table p(id text)'); a.commit()
b = sqlite3.connect('t.db'); print('B sees', b.execute('select count(*) from p').fetchone())
a.execute('BEGIN EXCLUSIVE')
for s in ('','-wal','-shm'):
    if os.path.exists('t.db'+s): os.rename('t.db'+s,'t.db.corrupt'+s)
a.rollback()
n = sqlite3.connect('t.db'); n.execute('PRAGMA journal_mode=WAL'); n.execute('create table p(id text)'); n.commit()
b.execute("insert into p values('installed-during-swap')"); b.commit(); print('B commit OK')
a.close(); b.close()
print('new db rows:', n.execute('select * from p').fetchall())
print('archived rows:', sqlite3.connect('t.db.corrupt').execute('select * from p').fetchall())
```
פלט:
```
B sees (0,)
B commit OK
new db rows: []
archived rows: [('installed-during-swap',)]
```

## 2. נעילות dart:io
```dart
import 'dart:io';
import 'dart:isolate';
const path = '/tmp/claude-exp/plugins_host.db.lock';
Future<String> tryLock(FileLock mode) async {
  final f = await File(path).open(mode: FileMode.append);
  try { await f.lock(mode); return 'OK'; }
  on FileSystemException catch (e) { await f.close(); return 'DENIED (${e.osError?.errorCode})'; }
}
Future<void> main(List<String> args) async {
  final role = args.first;
  if (role == 'holder') {
    final f = await File(path).open(mode: FileMode.append);
    await f.lock(FileLock.shared); print('holder pid=$pid holds SHARED');
    await Future.delayed(const Duration(seconds: 6)); return;
  }
  if (role == 'other') {
    print('other process: exclusive -> ${await tryLock(FileLock.exclusive)}');
    print('other process: shared    -> ${await tryLock(FileLock.shared)}'); return;
  }
  if (role == 'same') {
    final f = await File(path).open(mode: FileMode.append);
    await f.lock(FileLock.shared); print('same process: main isolate holds SHARED');
    print('same process: other isolate exclusive -> ${await Isolate.run(() => tryLock(FileLock.exclusive))}');
    final g = await File(path).open(mode: FileMode.append); await g.close();
    final p = await Process.run(Platform.resolvedExecutable, [Platform.script.toFilePath(), 'other']);
    stdout.write('after closing 2nd fd, child: ${p.stdout}');
  }
}
```
הרצה: `dart lock.dart holder &` ואז `dart lock.dart other`; אחר כך `dart lock.dart same`. פלט:
```
holder pid=7822 holds SHARED
other process: exclusive -> DENIED (11)
other process: shared    -> OK
---
same process: main isolate holds SHARED
same process: other isolate exclusive -> OK
after closing 2nd fd, child: other process: exclusive -> OK
other process: shared    -> OK
```

## 3. בקרה נקייה לסעיף 3 של ניסוי 2 (QA, ‏19.12)
בניסוי 2 ההרצה "same" לוקחת קודם נעילה ב-isolate, ולכן לא ברור אם הנעילה השתחררה בגלל סגירת ה-handle השני או בגלל ה-isolate. הרצה בלי isolate, ובנפרד isolate בלי handle שני:
```
main holds SHARED; before 2nd fd, child: exclusive -> DENIED (11), shared -> OK
after closing 2nd fd, child:          exclusive -> OK,          shared -> OK
---
main holds SHARED; other isolate exclusive -> OK
after isolate only, child:            exclusive -> DENIED (11), shared -> DENIED (11)
```
מסקנה: סגירת handle שני משחררת את נעילת התהליך כולו (אומת). נעילה של isolate אחר אינה נדחית, והיא הופכת את נעילת התהליך כולו לבלעדית.
