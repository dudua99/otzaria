DONE

#8173 real-app shots. Ubuntu 24.04 native build (no chroot), x86_64, 4 cpu; Flutter 3.50.1; rustc 1.100.1; clang-14; WPE 2.48.7 (api.github.com 403 -> release-URL fallback, sha256 verified) + lunar icu72/avif15/dav1d6 + libjpeg-turbo 2.1.5 (libjpeg.so.62, -DWITH_SIMD=OFF) in /opt/wpe-sdk/lib.
BEFORE: 33c88bb0f90dd9e9398106cccba41aa4c6c64fcc (upstream/dev). AFTER: e9b6b12ca (local, = cherry-pick of 995bb7855 63f83f4a3 a2af68b4d of fix/semantic-offline-buttons-8173 onto 33c88bb0f; clean).
Library v41-20261126162443 (DB only; parts and archive sha256 verified). Smart-search assets: model-meivin-qa491-int8-v1 (6 files, sha256 = the app's constants) + vectors-qa491-v41-20261126162443 (oxv.zst a6fad176...). Window 1280x1000, DPR 1, light theme, NotoSansHebrew-Regular, LANG=he_IL.UTF-8, nav rail Hebrew in every phase.
Order: before/notdl, after/notdl, after/installed (the app's own install job enableAndDownload from <root>/semantic-import, offline ON only for the job, 42 s), before/installed. Offline toggled with SettingsBloc UpdateOfflineMode (the same event the 'מקוון/מנותק' tile sends). Harness serves assets/semantic/catalog.json without 'recommended' (as 7686a).
The first before/notdl run was discarded (indexing started before the harness turned auto-index off).

## before_notdl log
```
phase=before scen=notdl portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he offline=false autoIndex=false
harness: catalog asset served without recommended=daas-p256-e4l8-v2
semantic availability at start: phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
settings opened; "מערכת" texts=2
before/notdl initial (online) offline=false stored=false avail=phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T805 R928 B869 card rect=L68 T725 R928 B1000 networkTile rect=L368 T126 R876 B150
  buttons(keys)={semantic-data-download: 1, semantic-data-update-now: 0, semantic-data-license: 0} texts={הורד: 1, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים עוד לא הורדו, הורד]
before/notdl offline offline=true stored=true avail=phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T805 R928 B869 card rect=L68 T725 R928 B1000 networkTile rect=L368 T271 R876 B295
  buttons(keys)={semantic-data-download: 1, semantic-data-update-now: 0, semantic-data-license: 0} texts={הורד: 1, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים עוד לא הורדו, הורד]
pre-shot notdl_offline navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready notdl_offline window=1280x1000 view=1280x1000 dpr=1.0
before/notdl online again offline=false stored=false avail=phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T805 R928 B869 card rect=L68 T725 R928 B1000 networkTile rect=L368 T126 R876 B150
  buttons(keys)={semantic-data-download: 1, semantic-data-update-now: 0, semantic-data-license: 0} texts={הורד: 1, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים עוד לא הורדו, הורד]
pre-shot notdl_online navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready notdl_online window=1280x1000 view=1280x1000 dpr=1.0
done
08:56:12 watching /root/w/shots_before_notdl
08:57:04 captured notdl_offline wid=8388611 size=1280x1000
08:57:11 captured notdl_online wid=8388611 size=1280x1000
08:57:12 finished
```
## after_notdl log
```
phase=after scen=notdl portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he offline=false autoIndex=false
harness: catalog asset served without recommended=daas-p256-e4l8-v2
semantic availability at start: phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
settings opened; "מערכת" texts=2
after/notdl initial (online) offline=false stored=false avail=phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T805 R928 B869 card rect=L68 T725 R928 B1000 networkTile rect=L368 T126 R876 B150
  buttons(keys)={semantic-data-download: 1, semantic-data-update-now: 0, semantic-data-license: 0} texts={הורד: 1, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים עוד לא הורדו, הורד]
after/notdl offline offline=true stored=true avail=phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T805 R928 B869 card rect=L68 T725 R928 B1000 networkTile rect=L368 T271 R876 B295
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 0, semantic-data-license: 0} texts={הורד: 0, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים עוד לא הורדו]
pre-shot notdl_offline navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready notdl_offline window=1280x1000 view=1280x1000 dpr=1.0
after/notdl online again offline=false stored=false avail=phase=needsDownload consent=true usable=false installedDataUsable=false staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T805 R928 B869 card rect=L68 T725 R928 B1000 networkTile rect=L368 T126 R876 B150
  buttons(keys)={semantic-data-download: 1, semantic-data-update-now: 0, semantic-data-license: 0} texts={הורד: 1, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים עוד לא הורדו, הורד]
pre-shot notdl_online navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready notdl_online window=1280x1000 view=1280x1000 dpr=1.0
done
08:58:15 watching /root/w/shots_after_notdl
09:00:10 captured notdl_offline wid=8388611 size=1280x1000
09:00:18 captured notdl_online wid=8388611 size=1280x1000
09:00:19 finished
```
## after_installed log
```
phase=after scen=installed portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he offline=false autoIndex=false
harness: catalog asset served without recommended=daas-p256-e4l8-v2
semantic availability at start: phase=needsDownload consent=true usable=false installedDataUsable=false staged=true hidden=null failure=null:null progress=-
semantic data not ready: running the app install job (enableAndDownload) from <root>/semantic-import
offline mode ON for the install job only
install job finished in 42s: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
settings opened; "מערכת" texts=2
after/installed initial (online) offline=false stored=false avail=phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T740 R928 B804 card rect=L68 T660 R928 B1000 networkTile rect=L368 T61 R876 B85
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 1, semantic-data-license: 1} texts={הורד: 0, בדוק עדכון: 1, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים מותקנים ומוכנים, בדוק עדכון]
after/installed offline offline=true stored=true avail=phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T740 R928 B804 card rect=L68 T660 R928 B1000 networkTile rect=L368 T206 R876 B230
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 0, semantic-data-license: 1} texts={הורד: 0, בדוק עדכון: 0, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים מותקנים ומוכנים]
pre-shot installed_offline navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready installed_offline window=1280x1000 view=1280x1000 dpr=1.0
after/installed online again offline=false stored=false avail=phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T740 R928 B804 card rect=L68 T660 R928 B1000 networkTile rect=L368 T61 R876 B85
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 1, semantic-data-license: 1} texts={הורד: 0, בדוק עדכון: 1, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים מותקנים ומוכנים, בדוק עדכון]
pre-shot installed_online navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready installed_online window=1280x1000 view=1280x1000 dpr=1.0
done
09:00:30 watching /root/w/shots_after_installed
09:03:00 captured installed_offline wid=8388611 size=1280x1000
09:03:08 captured installed_online wid=8388611 size=1280x1000
09:03:08 finished
```
## before_installed log
```
phase=before scen=installed portable=false root=/root/.local/share/otzaria lib=/root/.local/share/otzaria/books
tour visible: 0
env LANG=he_IL.UTF-8 platformLocale=he settingsLanguage=he offline=false autoIndex=false
harness: catalog asset served without recommended=daas-p256-e4l8-v2
semantic availability at start: phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
settings opened; "מערכת" texts=2
before/installed initial (online) offline=false stored=false avail=phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T740 R928 B804 card rect=L68 T660 R928 B1000 networkTile rect=L368 T61 R876 B85
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 1, semantic-data-license: 1} texts={הורד: 0, בדוק עדכון: 1, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים מותקנים ומוכנים, בדוק עדכון]
before/installed offline offline=true stored=true avail=phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T740 R928 B804 card rect=L68 T660 R928 B1000 networkTile rect=L368 T206 R876 B230
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 1, semantic-data-license: 1} texts={הורד: 0, בדוק עדכון: 1, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים מותקנים ומוכנים, בדוק עדכון]
pre-shot installed_offline navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready installed_offline window=1280x1000 view=1280x1000 dpr=1.0
before/installed online again offline=false stored=false avail=phase=ready consent=true usable=true installedDataUsable=true staged=false hidden=null failure=null:null progress=-
  statusTile=1 rect=L68 T740 R928 B804 card rect=L68 T660 R928 B1000 networkTile rect=L368 T61 R876 B85
  buttons(keys)={semantic-data-download: 0, semantic-data-update-now: 1, semantic-data-license: 1} texts={הורד: 0, בדוק עדכון: 1, התקן: 0, נסה שוב: 0, ביטול: 0, מקוון: 1, מנותק: 1}
  status tile texts=[, מצב הנתונים, הנתונים מותקנים ומוכנים, בדוק עדכון]
pre-shot installed_online navRail he={ספרייה: 2, איתור: 1, עיון: 1, חיפוש: 1, כלים: 2, הגדרות: 3} en={Library: 0, Find: 0, Learn: 0, Search: 0, Tools: 0, Settings: 0} hebrewUi=true indexingTexts=[] progressIndicators=0 snackbars=0 dialogs=0
ready installed_online window=1280x1000 view=1280x1000 dpr=1.0
done
09:04:25 watching /root/w/shots_before_installed
09:06:23 captured installed_offline wid=8388611 size=1280x1000
09:06:31 captured installed_online wid=8388611 size=1280x1000
09:06:32 finished
```
## PNGs (qa-shots/8173-real @ b2a31cf33a75590bad2e21598b762f07c764a320)
after_installed_offline.png 1280x1000
after_installed_online.png 1280x1000
after_notdl_offline.png 1280x1000
after_notdl_online.png 1280x1000
before_installed_offline.png 1280x1000
before_installed_online.png 1280x1000
before_notdl_offline.png 1280x1000
before_notdl_online.png 1280x1000
installed_offline_before_after.png 2568x1000
installed_offline_card_before_after.png 1768x350
notdl_offline_before_after.png 2568x1000
notdl_offline_card_before_after.png 1768x285

*_card_before_after = crop x60 w880 of the card (installed y650-1000, notdl y715-1000), before | 8px grey | after. *_before_after = full windows, before | after.
compare -metric AE before vs after: installed_offline 3690, notdl_offline 2418, installed_online 0, notdl_online 0.

## Test file (local only, integration_test/shots_8173_test.dart)
```dart
// Local-only helper for the #8173 screenshots (never committed).
// Real Otzaria Linux app: Settings -> מערכת -> "נתוני חיפוש חכם" card,
// offline mode ON/OFF, data not downloaded / installed. shot_watch.sh captures.
// Run: flutter test integration_test/shots_8173_test.dart -d linux
//   --dart-define=SHOTS_DIR=<dir> --dart-define=PHASE=<before|after> --dart-define=SCEN=<notdl|installed>

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/indexing/models/index_update_mode.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/navigation/bloc/navigation_bloc.dart';
import 'package:otzaria/navigation/bloc/navigation_event.dart';
import 'package:otzaria/navigation/bloc/navigation_state.dart';
import 'package:otzaria/search_feedback/search_feedback_service.dart';
import 'package:otzaria/semantic_search/models/semantic_availability.dart';
import 'package:otzaria/semantic_search/repository/semantic_search_repository.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_repository.dart';
import 'package:otzaria/tabs/bloc/tabs_bloc.dart';
import 'package:otzaria/tabs/bloc/tabs_event.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('SHOTS_DIR');
const _phase = String.fromEnvironment('PHASE', defaultValue: 'before');
const _scen = String.fromEnvironment('SCEN', defaultValue: 'notdl');

void _note(String s) {
  // ignore: avoid_print
  print('[SHOTS] $s');
  File('$_dir/log.txt').writeAsStringSync('$s\n', mode: FileMode.append);
}

Never _abort(String why, int code) {
  _note('ABORT: $why');
  File('$_dir/finished.txt').writeAsStringSync('fail');
  exit(code);
}

Future<void> _pumpFor(WidgetTester tester, Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<bool> _waitUntil(
  WidgetTester tester,
  bool Function() ok, {
  Duration timeout = const Duration(minutes: 3),
  bool throwOnTimeout = true,
}) async {
  final end = DateTime.now().add(timeout);
  while (!ok()) {
    if (DateTime.now().isAfter(end)) {
      if (throwOnTimeout) throw StateError('timeout');
      return false;
    }
    await tester.pump(const Duration(milliseconds: 200));
  }
  return true;
}

const _navHe = ['ספרייה', 'איתור', 'עיון', 'חיפוש', 'כלים', 'הגדרות'];
const _navEn = ['Library', 'Find', 'Learn', 'Search', 'Tools', 'Settings'];

List<String> _busyTexts() => [
  for (final e in find.byType(RichText).evaluate())
    if ((e.widget as RichText).text.toPlainText().contains('אינדוקס'))
      (e.widget as RichText).text.toPlainText().trim(),
];

int _progressCount() =>
    find.byType(CircularProgressIndicator).evaluate().length +
    find.byType(LinearProgressIndicator).evaluate().length;

bool _uiCheck(String label) {
  final he = {for (final t in _navHe) t: find.text(t).evaluate().length};
  final en = {for (final t in _navEn) t: find.text(t).evaluate().length};
  final heOk = he.values.where((c) => c > 0).length >= 5;
  final enAny = en.values.any((c) => c > 0);
  final busy = _busyTexts();
  final prog = _progressCount();
  final snacks = find.byType(SnackBar).evaluate().length;
  final dialogs = find.byType(Dialog).evaluate().length;
  _note(
    '$label navRail he=$he en=$en hebrewUi=${heOk && !enAny} '
    'indexingTexts=$busy progressIndicators=$prog '
    'snackbars=$snacks dialogs=$dialogs',
  );
  return heOk && !enAny && busy.isEmpty && prog == 0 && snacks == 0 && dialogs == 0;
}

Future<void> _shot(WidgetTester tester, String name) async {
  await _pumpFor(tester, const Duration(seconds: 3));
  var ok = _uiCheck('pre-shot $name');
  final until = DateTime.now().add(const Duration(minutes: 3));
  while (!ok && DateTime.now().isBefore(until)) {
    await _pumpFor(tester, const Duration(seconds: 5));
    ok = _uiCheck('pre-shot $name (waiting)');
  }
  if (!ok) _abort('UI not clean before shot $name', 5);
  final size = await windowManager.getSize();
  final view = tester.view;
  _note(
    'ready $name window=${size.width.round()}x${size.height.round()} '
    'view=${view.physicalSize.width.round()}x${view.physicalSize.height.round()} dpr=${view.devicePixelRatio}',
  );
  File('$_dir/ready_$name.txt').writeAsStringSync(name);
  final done = File('$_dir/done_$name.txt');
  await _waitUntil(tester, () => done.existsSync(), timeout: const Duration(seconds: 90));
}

String _r(Rect? r) => r == null
    ? '-'
    : 'L${r.left.round()} T${r.top.round()} R${r.right.round()} B${r.bottom.round()}';

Rect? _rectOf(Element e) {
  final box = e.renderObject;
  if (box is! RenderBox || !box.hasSize || !box.attached) return null;
  return box.localToGlobal(Offset.zero) & box.size;
}

String _avail(SemanticAvailability a) =>
    'phase=${a.phase.name} consent=${a.consentGranted} usable=${a.isUsable} '
    'installedDataUsable=${a.installedDataUsable} staged=${a.stagedDataFound} '
    'hidden=${a.hiddenReason?.name} failure=${a.failure?.kind.name}:${a.failure?.message} '
    'progress=${a.progress == null ? '-' : '${a.progress!.item.name} ${a.progress!.receivedBytes}/${a.progress!.totalBytes} step=${a.progress!.step}/${a.progress!.stepCount}'}';

List<String> _textsUnder(Finder root) => [
  for (final e in find.descendant(of: root, matching: find.byType(RichText)).evaluate())
    (e.widget as RichText).text.toPlainText(),
];

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('semantic data card offline (#8173) $_phase $_scen', timeout: Timeout.none, (tester) async {
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _note('FLUTTER ERROR ${d.exceptionAsString()}\n${d.stack}');
      prevOnError?.call(d);
    };
    WidgetsApp.debugAllowBannerOverride = false;
    // HARNESS ONLY (as run 7686a): serve the bundled catalog without
    // "recommended" so the app takes its built-in qa491 model path, whose
    // assets are reachable here.
    final messenger = binding.defaultBinaryMessenger as TestDefaultBinaryMessenger;
    messenger.setMockMessageHandler('flutter/assets', (message) async {
      final real = await messenger.delegate.send('flutter/assets', message);
      final key = utf8.decode(message!.buffer.asUint8List(message.offsetInBytes, message.lengthInBytes));
      if (key != 'assets/semantic/catalog.json' || real == null) return real;
      final json = jsonDecode(utf8.decode(real.buffer.asUint8List(real.offsetInBytes, real.lengthInBytes))) as Map<String, dynamic>;
      _note('harness: catalog asset served without recommended=${json['recommended']}');
      json.remove('recommended');
      return ByteData.sublistView(Uint8List.fromList(utf8.encode(jsonEncode(json))));
    });
    app.main(const <String>[]);
    await _waitUntil(tester, () => find.byType(App).evaluate().isNotEmpty);
    await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    await Settings.setValue<bool>(SettingsRepository.keyAutoUpdateIndex, false);
    await Settings.setValue<String>(SettingsRepository.keySettingsLanguage, 'he');
    final libPath = await AppPaths.getLibraryPath();
    final root = await AppPaths.getDataRootPath();
    final expected = '${Platform.environment['HOME']}/.local/share/otzaria/books';
    _note('phase=$_phase scen=$_scen portable=${AppPaths.isPortable} root=$root lib=$libPath');
    if (libPath != expected) _abort('library path $libPath != $expected', 3);
    final ctx = tester.element(find.byType(App));
    final tabs = ctx.read<TabsBloc>();
    final settings = ctx.read<SettingsBloc>();
    for (var i = 0; i < 10; i++) {
      await _pumpFor(tester, const Duration(seconds: 1));
    }
    final skip = find.text('דלג — אגלה לבד');
    _note('tour visible: ${skip.evaluate().length}');
    if (skip.evaluate().isNotEmpty) {
      await tester.tap(skip.first);
      await _pumpFor(tester, const Duration(seconds: 2));
    }
    settings.add(const UpdateIndexUpdateMode(IndexUpdateMode.off));
    settings.add(const UpdateSettingsLanguageCode('he'));
    settings.add(const UpdateThemeMode(ThemeMode.light));
    settings.add(const UpdateOfflineMode(false));
    tabs.add(CloseAllTabs());
    await _pumpFor(tester, const Duration(seconds: 2));
    await windowManager.setSize(const Size(1280, 1000));
    await windowManager.setPosition(Offset.zero);
    _note(
      'env LANG=${Platform.environment['LANG']} platformLocale=${PlatformDispatcher.instance.locale} '
      'settingsLanguage=${settings.state.settingsLanguageCode} offline=${settings.state.isOfflineMode} '
      'autoIndex=${Settings.getValue<bool>(SettingsRepository.keyAutoUpdateIndex)}',
    );

    final repo = SemanticSearchRepository.instance;
    var a = await repo.refresh();
    _note('semantic availability at start: ${_avail(a)}');
    if (!a.consentGranted) {
      await SearchFeedbackService.instance.grant();
      a = await repo.refresh();
      _note('consent granted via SearchFeedbackService: ${_avail(a)}');
    }
    if (_scen == 'installed' && !a.isUsable) {
      _note('semantic data not ready: running the app install job (enableAndDownload) from <root>/semantic-import');
      final sub = repo.availabilityChanges.listen((x) {
        if (x.progress?.step != null || x.phase != SemanticAvailabilityPhase.downloading) {
          _note('  availability ${_avail(x)}');
        }
      });
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, true);
      _note('offline mode ON for the install job only');
      final started = DateTime.now();
      var finished = false;
      repo.enableAndDownload().whenComplete(() => finished = true);
      await _waitUntil(tester, () => finished, timeout: const Duration(minutes: 40));
      await sub.cancel();
      await Settings.setValue<bool>(SettingsRepository.keyOfflineMode, false);
      a = await repo.refresh();
      _note('install job finished in ${DateTime.now().difference(started).inSeconds}s: ${_avail(a)}');
    }
    if (_scen == 'installed' && a.phase != SemanticAvailabilityPhase.ready) {
      _abort('expected ready: ${_avail(a)}', 8);
    }
    if (_scen == 'notdl' && (a.phase != SemanticAvailabilityPhase.needsDownload || a.stagedDataFound)) {
      _abort('expected needsDownload without staged data: ${_avail(a)}', 8);
    }

    // ---- Settings -> מערכת
    ctx.read<NavigationBloc>().add(const NavigateToScreen(Screen.settings));
    await _pumpFor(tester, const Duration(seconds: 3));
    final sysTab = find.text('מערכת');
    _note('settings opened; "מערכת" texts=${sysTab.evaluate().length}');
    await tester.tap(sysTab.first);
    await _pumpFor(tester, const Duration(seconds: 3));

    Future<void> describe(String label) async {
      final status = find.byKey(const ValueKey('semantic-data-status'));
      final card = find.ancestor(of: status, matching: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'SettingsCard'));
      final btn = <String, int>{
        for (final k in ['semantic-data-download', 'semantic-data-update-now', 'semantic-data-license'])
          k: find.byKey(ValueKey(k)).evaluate().length,
      };
      final texts = {
        for (final t in ['הורד', 'בדוק עדכון', 'התקן', 'נסה שוב', 'ביטול', 'מקוון', 'מנותק'])
          t: find.text(t).evaluate().length,
      };
      final net = find.text('סינכרון ומצב רשת');
      _note(
        '$label offline=${settings.state.isOfflineMode} '
        'stored=${Settings.getValue<bool>(SettingsRepository.keyOfflineMode)} '
        'avail=${_avail(repo.availability)}\n'
        '  statusTile=${status.evaluate().length} rect=${_r(status.evaluate().isEmpty ? null : _rectOf(status.evaluate().first))} '
        'card rect=${_r(card.evaluate().isEmpty ? null : _rectOf(card.evaluate().first))} '
        'networkTile rect=${_r(net.evaluate().isEmpty ? null : _rectOf(net.evaluate().first))}\n'
        '  buttons(keys)=$btn texts=$texts\n'
        '  status tile texts=${status.evaluate().isEmpty ? [] : _textsUnder(status)}',
      );
    }

    Future<void> scrollToCard() async {
      final status = find.byKey(const ValueKey('semantic-data-status'));
      await _waitUntil(tester, () => status.evaluate().isNotEmpty, timeout: const Duration(seconds: 30), throwOnTimeout: false);
      if (status.evaluate().isEmpty) {
        // the column is lazily laid out: scroll down until the card is built
        final scrollable = find.byType(Scrollable);
        for (var i = 0; i < 20 && status.evaluate().isEmpty; i++) {
          await tester.drag(scrollable.last, const Offset(0, -300));
          await _pumpFor(tester, const Duration(milliseconds: 500));
        }
      }
      if (status.evaluate().isEmpty) _abort('semantic card not found', 7);
      final card = find.ancestor(of: status, matching: find.byWidgetPredicate((w) => w.runtimeType.toString() == 'SettingsCard'));
      await Scrollable.ensureVisible(card.evaluate().first, alignment: 1.0);
      await _pumpFor(tester, const Duration(seconds: 2));
    }

    Future<void> setOffline(bool v) async {
      settings.add(UpdateOfflineMode(v));
      await _pumpFor(tester, const Duration(seconds: 2));
      await scrollToCard();
    }

    await scrollToCard();
    await describe('$_phase/$_scen initial (online)');
    await setOffline(true);
    await describe('$_phase/$_scen offline');
    await _shot(tester, '${_scen}_offline');
    await setOffline(false);
    await describe('$_phase/$_scen online again');
    await _shot(tester, '${_scen}_online');
    _note('done');
    File('$_dir/finished.txt').writeAsStringSync('ok');
  });
}
```
## run.sh
```bash
#!/bin/bash
# usage: run.sh <phase> <scen>
P=$1; S=$2
. /root/sh/env.sh
rm -rf /root/w/shots_${P}_$S; mkdir -p /root/w/shots_${P}_$S /root/w/out
bash /root/sh/shot_watch.sh /root/w/shots_${P}_$S /root/w/out ${P} &
cd /home/user/otzaria
flutter test integration_test/shots_8173_test.dart -d linux --timeout none --dart-define=SHOTS_DIR=/root/w/shots_${P}_$S --dart-define=PHASE=$P --dart-define=SCEN=$S > /root/w/run_${P}_$S.log 2>&1
echo "EXIT $?" >> /root/w/run_${P}_$S.log
touch /root/w/shots_${P}_$S/finished.txt
```
