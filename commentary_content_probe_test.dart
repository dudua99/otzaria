import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/data/data_providers/book_composite_key.dart';
import 'package:otzaria/data/data_providers/library_provider_manager.dart';
import 'package:otzaria/models/book_source.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/models/links.dart';
import 'package:otzaria/settings/engine/settings_bloc.dart';
import 'package:otzaria/settings/engine/settings_event.dart';
import 'package:otzaria/settings/engine/settings_state.dart';
import 'package:otzaria/shortcuts/shortcut_helper.dart';
import 'package:otzaria/shortcuts/shortcut_validator.dart';
import 'package:otzaria/text_book/bloc/text_book_bloc.dart';
import 'package:otzaria/text_book/bloc/text_book_state.dart';
import 'package:otzaria/text_book/view/commentary_list_base.dart';
import 'package:otzaria/text_book/view/error_report_dialog.dart';
import 'package:otzaria/utils/ui/context_menu_utils.dart';
import 'package:otzaria/text_display/models/text_display_profile.dart';
import 'package:otzaria/widgets/misc/app_menu_exports.dart';
import 'package:otzaria/widgets/misc/progressive_scrolling.dart';

import '../../test_helpers/fake_commentary_library_provider.dart';
import '../../test_helpers/memory_cache_provider.dart';
import '../../test_helpers/stub_text_book_bloc.dart';

import 'dart:convert';
import 'dart:io';
import 'package:flutter/rendering.dart';
import 'dart:ui' show ImageByteFormat;
import 'package:otzaria/widgets/commentary/commentary_content.dart';
import 'package:otzaria/text_book/view/text_correction_editor.dart';

class _RashbaProvider extends FakeCommentaryLibraryProvider {
  _RashbaProvider(this.text);
  final String text;
  @override
  Future<String> getLinkContent(Link link) async => text;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await Settings.init(cacheProvider: MemoryCacheProvider());
  });
  final all = (jsonDecode(File('/tmp/w8332/rashba.json').readAsStringSync()) as List).cast<String>();
  for (final li in const [3, 4, 6, 11])
  for (final dpr in const [1.0, 1.25, 1.5])
  testWidgets('cc probe L$li dpr=$dpr', (tester) async {
    await tester.runAsync(() async {
      for (final e in {'NotoRashiHebrew': ['fonts/NotoRashiHebrew-VariableFont_wght.ttf']}.entries) {
        final f = FontLoader(e.key);
        for (final a in e.value) { f.addFont(rootBundle.load(a)); }
        await f.load();
      }
    });
    tester.view.physicalSize = Size(520 * dpr, 3000 * dpr);
    tester.view.devicePixelRatio = dpr;
    addTearDown(tester.view.reset);
    final provider = _RashbaProvider(all[li]);
    LibraryProviderManager.instance.resetForTesting();
    LibraryProviderManager.instance.seedMappingsForTesting(
      mapping: {BookCompositeKey.create(title: 'מפרש בדיקה', categoryId: 1, fileType: 'txt'): provider},
      providers: [provider],
    );
    final textBookBloc = StubTextBookBloc(_loadedState());
    final settingsBloc = _TestSettingsBloc(SettingsState.initial());
    addTearDown(textBookBloc.close);
    addTearDown(settingsBloc.close);
    String? selected;
    final rbKey = GlobalKey();
    Future<(int, int, List<int>)> grab() async {
      final b = rbKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      late List<int> px; late int w, h;
      await tester.runAsync(() async {
        final img = await b.toImage(pixelRatio: 1);
        final bd = await img.toByteData(format: ImageByteFormat.rawRgba);
        px = bd!.buffer.asUint8List().toList(); w = img.width; h = img.height;
        img.dispose();
      });
      return (w, h, px);
    }
    final link = Link(heRef: 'בבא בתרא ב.', index1: 1, path2: 'מפרש בדיקה.txt', index2: li + 1, connectionType: 'COMMENTARY', targetCategoryId: 1, targetFileType: 'txt');
    await tester.pumpWidget(MaterialApp(
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: MultiBlocProvider(
          providers: [
            BlocProvider<TextBookBloc>.value(value: textBookBloc),
            BlocProvider<SettingsBloc>.value(value: settingsBloc),
          ],
          child: Scaffold(
            body: RepaintBoundary(key: rbKey, child: SelectionArea(
              onSelectionChanged: (s) => selected = s?.plainText,
              child: SingleChildScrollView(
                child: CommentaryContent(
                  link: link,
                  fontSize: 18,
                  openBookCallback: (_) {},
                  displayProfile: TextDisplayProfile.defaults,
                ),
              ),
            )),
          ),
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
    await tester.pumpAndSettle();
    final key = all[li].replaceAll(RegExp(r'<[^>]+>'), '').trim().substring(0, 12);
    RenderParagraph? para;
    void visit(RenderObject o) {
      if (para != null) return;
      if (o is RenderParagraph && o.text.toPlainText().contains(key)) { para = o; return; }
      o.visitChildren(visit);
    }
    visit(tester.binding.renderViews.first);
    if (para == null) { print('NO PARA L$li'); return; }
    final p = para!;
    print('PTYPE ${p.runtimeType}');
    final text = p.text.toPlainText();
    final ws = RegExp(r'\S+').allMatches(text).toList();
    final pick = <int>{for (var k = 0; k < 6; k++) k};
    for (var i = text.indexOf('\n'); i >= 0; i = text.indexOf('\n', i + 1)) {
      final before = ws.lastIndexWhere((m) => m.end <= i);
      for (var k = before - 4; k <= before + 1; k++) { if (k >= 0 && k < ws.length - 1) pick.add(k); }
    }
    for (final wi in pick) {
      final w = ws[wi];
      final nx = ws[wi + 1];
      final boxes = p.getBoxesForSelection(TextSelection(baseOffset: w.start, extentOffset: w.end));
      final nboxes = p.getBoxesForSelection(TextSelection(baseOffset: nx.start, extentOffset: nx.end));
      if (boxes.isEmpty || nboxes.isEmpty) continue;
      final rect = boxes.first.toRect();
      final nrect = nboxes.first.toRect();
      if ((nrect.center.dy - rect.center.dy).abs() > 2) continue;
      final y = rect.center.dy;
      final gap = rect.left - nrect.right;
      final targets = <String, double>{
        'inLast': rect.left + 1, 'edge': rect.left,
        'space1/4': rect.left - gap * 0.25, 'space1/2': rect.left - gap * 0.5, 'space3/4': rect.left - gap * 0.75,
        'next+0': nrect.right, 'next-1': nrect.right - 1, 'next-2': nrect.right - 2, 'next-3': nrect.right - 3,
      };
      for (final t in targets.entries) {
        final from = p.localToGlobal(Offset(rect.right - 1, y));
        final to = p.localToGlobal(Offset(t.value, y));
        selected = null;
        final g = await tester.startGesture(from, kind: PointerDeviceKind.mouse);
        await tester.pump(const Duration(milliseconds: 50));
        await g.moveTo(Offset.lerp(from, to, 0.5)!);
        await tester.pump(const Duration(milliseconds: 50));
        await g.moveTo(to);
        await tester.pump(const Duration(milliseconds: 50));
        await g.up();
        await tester.pumpAndSettle();
        print('DPR$dpr L$li word=[${w.group(0)}] next=[${nx.group(0)}] at=${t.key} gap=${gap.toStringAsFixed(1)}');
        if (const bool.fromEnvironment('hl') && dpr == 1.0 && (t.key == 'inLast' || t.key == 'space1/2')) {
          final (iw, ih, px) = await grab();
          final o = p.localToGlobal(Offset.zero);
          final y0 = (o.dy + rect.top + 2).round(), y1 = (o.dy + rect.bottom - 2).round();
          bool isHl(int x, int y) { final i = (y * iw + x) * 4; final r = px[i], g = px[i + 1], bl = px[i + 2]; return bl >= 50 && bl > r + 15; }
          final hlCols = <int>[];
          for (var x = 0; x < iw; x++) { var c = 0; for (var y = y0; y < y1; y++) { if (isHl(x, y)) c++; } if (c > (y1 - y0) ~/ 3) hlCols.add(x); }
          if (wi == 0) {
            final cnt = <String, int>{};
            for (var x = 0; x < iw; x++) { for (var y = y0; y < y1; y++) { final i = (y * iw + x) * 4; final k = '${px[i]},${px[i+1]},${px[i+2]}'; cnt[k] = (cnt[k] ?? 0) + 1; } }
            final top = cnt.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
            print('COLORS sel=[$selected] ${top.take(6).map((e) => '${e.key}x${e.value}').join(' ')}');
          }
          final hlL = hlCols.isEmpty ? -1 : hlCols.first, hlR = hlCols.isEmpty ? -1 : hlCols.last;
          final wl = (o.dx + rect.left).round(), wr = (o.dx + rect.right).round();
          final nl = (o.dx + nrect.left).round(), nr = (o.dx + nrect.right).round();
          // ink columns of the next word (dark pixels), from the box of the next word
          var nextInkCovered = 0;
          for (var x = nl; x <= nr; x++) { if (hlCols.contains(x)) nextInkCovered++; }
          final onBr = text.indexOf('\n', w.end) >= 0 && !RegExp(r'\S').hasMatch(text.substring(w.end, text.indexOf('\n', w.end)).replaceAll(nx.group(0)!, '')) ;
          print('HLPX L$li word=[${w.group(0)}] at=${t.key} hl=[$hlL,$hlR] word=[$wl,$wr] next=[$nl,$nr] nextCovered=$nextInkCovered');
        }
        print('PROBE8332 sel=[$selected] rs=c rsText=[]');
        final tgt = selected == null ? null : buildCorrectionTemplate(all[li], selected!).target;
        print('PROBE8332 target=[${tgt != null && tgt.length < 80 ? tgt : 'WHOLE'}] tpl=[x]');
        await tester.tapAt(const Offset(2, 2990));
        await tester.pumpAndSettle();
      }
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
TextBookLoaded _loadedState() {
  final link = Link(
    heRef: 'בראשית א',
    index1: 1,
    path2: 'מפרש בדיקה.txt',
    index2: 1,
    connectionType: 'COMMENTARY',
    targetCategoryId: 1,
    targetFileType: 'txt',
  );

  return TextBookLoaded(
    book: TextBook(title: 'ספר בדיקה'),
    showLeftPane: false,
    content: const ['שורה א'],
    fontSize: 18,
    showSplitView: false,
    activeCommentators: const ['מפרש בדיקה'],
    commentatorGroups: const [],
    availableCommentators: const ['מפרש בדיקה'],
    links: [link],
    visibleLinks: const [],
    linksByLine: {
      1: [link],
    },
    tableOfContents: const [],
    removeNikud: false,
    visibleIndices: const [0],
    selectedIndex: 0,
    searchText: '',
  );
}

class _TestSettingsBloc extends Bloc<SettingsEvent, SettingsState>
    implements SettingsBloc {
  _TestSettingsBloc(super.initialState) {
    on<SettingsEvent>((event, emit) {});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
