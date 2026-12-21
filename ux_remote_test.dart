// UX remote-control harness for black-box usability walks (local only, never committed to a PR).
//
// Runs the REAL Otzaria app and executes one user action at a time, read from $UX_DIR/cmd.json
// (written by ux.sh). After each action it writes $UX_DIR/out_<id>.txt: what changed and what is
// on screen now, as a screen-reader-like list (visible text, buttons, fields, icons by shape).
//
// Run (Linux, Xvfb):
//   flutter test integration_test/ux_remote_test.dart -d linux --timeout none \
//     --dart-define=UX_DIR=/tmp/ux --dart-define=UX_TOUR=skip   # or UX_TOUR=show
//
// Ops (JSON keys): see ux.sh / UX_RULES.md.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:otzaria/app.dart';
import 'package:otzaria/core/app_paths.dart';
import 'package:otzaria/main.dart' as app;
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tour/models/tour_steps.dart';
import 'package:window_manager/window_manager.dart';

const _dir = String.fromEnvironment('UX_DIR', defaultValue: '/tmp/ux');
const _tour = String.fromEnvironment('UX_TOUR', defaultValue: 'skip');
const _winW = int.fromEnvironment('UX_W', defaultValue: 1536);
const _winH = int.fromEnvironment('UX_H', defaultValue: 864);

late WidgetTester _t;
final _sw = Stopwatch()..start();
Duration get _now => Duration(microseconds: _sw.elapsedMicroseconds);
TestGesture? _left;
Offset _mousePos = const Offset(5, 5);
final Map<int, Rect> _lastRects = {};
int _errors = 0;
final List<String> _errorFirstLines = [];
Map<String, String> _iconNames = {};
Set<String> _textsBefore = {};

void _log(String s) {
  final ts = DateTime.now().toIso8601String().substring(11, 19);
  // ignore: avoid_print
  print('[UX] $ts $s');
  File('$_dir/session.log')
      .writeAsStringSync('$ts $s\n', mode: FileMode.append, flush: true);
}

Future<void> _pumpFor(Duration d) async {
  final end = DateTime.now().add(d);
  while (DateTime.now().isBefore(end)) {
    await _t.pump(const Duration(milliseconds: 50));
  }
}

/// Waits for the UI to calm down: at least [minMs], at most [maxMs].
Future<void> _settle({int minMs = 800, int maxMs = 4000}) async {
  await _pumpFor(Duration(milliseconds: minMs));
  final end = DateTime.now().add(Duration(milliseconds: maxMs - minMs));
  while (_t.binding.hasScheduledFrame && DateTime.now().isBefore(end)) {
    await _t.pump(const Duration(milliseconds: 100));
  }
}

// ---------------------------------------------------------------- semantics

class _N {
  _N(this.id, this.data, this.rect);
  final int id;
  final SemanticsData data;
  final Rect rect;

  bool flag(SemanticsFlag f) => data.hasFlag(f);
  bool get tappable =>
      data.hasAction(SemanticsAction.tap) ||
      data.hasAction(SemanticsAction.longPress) ||
      flag(SemanticsFlag.isButton) ||
      flag(SemanticsFlag.isLink) ||
      flag(SemanticsFlag.isTextField) ||
      flag(SemanticsFlag.hasCheckedState) ||
      flag(SemanticsFlag.hasToggledState) ||
      flag(SemanticsFlag.isSlider);
  String get label => data.label.replaceAll('\n', ' ⏎ ').trim();
  String get tooltip => data.tooltip.replaceAll('\n', ' ').trim();
  String get value => data.value.replaceAll('\n', ' ⏎ ').trim();
  String get hint => data.hint.replaceAll('\n', ' ').trim();
}

Iterable<SemanticsNode> _roots() sync* {
  for (final v in RendererBinding.instance.renderViews) {
    final r = v.owner?.semanticsOwner?.rootSemanticsNode;
    if (r != null) yield r;
  }
}

Rect _globalRect(SemanticsNode n) {
  var r = n.rect;
  SemanticsNode? c = n;
  while (c != null) {
    final m = c.transform;
    if (m != null) r = MatrixUtils.transformRect(m, r);
    c = c.parent;
  }
  final dpr = _t.view.devicePixelRatio;
  return Rect.fromLTRB(r.left / dpr, r.top / dpr, r.right / dpr, r.bottom / dpr);
}

Size get _screen => _t.view.physicalSize / _t.view.devicePixelRatio;

List<_N> _collect() {
  final out = <_N>[];
  final screen = Offset.zero & _screen;
  void visit(SemanticsNode n) {
    if (n.isMergedIntoParent) return;
    final d = n.getSemanticsData();
    final r = _globalRect(n);
    final hidden = d.hasFlag(SemanticsFlag.isHidden) || n.isInvisible;
    final onScreen = r.width > 1 && r.height > 1 && r.overlaps(screen);
    if (!hidden && onScreen) {
      final hasText = d.label.trim().isNotEmpty ||
          d.value.trim().isNotEmpty ||
          d.tooltip.trim().isNotEmpty ||
          d.hint.trim().isNotEmpty;
      final node = _N(n.id, d, r);
      if (hasText || node.tappable) out.add(node);
    }
    n.visitChildren((c) {
      visit(c);
      return true;
    });
  }

  for (final r in _roots()) {
    visit(r);
  }
  // Reading order for a Hebrew UI: top to bottom, then right to left.
  out.sort((a, b) {
    final dy = (a.rect.top / 8).round() - (b.rect.top / 8).round();
    if (dy != 0) return dy;
    return b.rect.right.compareTo(a.rect.right);
  });
  for (final n in out) {
    _lastRects[n.id] = n.rect;
  }
  return out;
}

/// Visible icons: (rect, shape name). The shape name is what the user SEES (e.g. "bookmark"),
/// never the tooltip.
List<(Rect, String)> _icons() {
  final out = <(Rect, String)>[];
  Iterable<Element> els;
  try {
    els = find.byType(Icon).hitTestable().evaluate().toList();
  } catch (_) {
    els = find.byType(Icon).evaluate().toList();
    _log('icons: hit test failed, listing all icons');
  }
  for (final e in els) {
    final ro = e.renderObject;
    if (ro is! RenderBox || !ro.attached || !ro.hasSize) continue;
    final ic = (e.widget as Icon).icon;
    if (ic == null) continue;
    final hex = ic.codePoint.toRadixString(16).toLowerCase();
    final name = _iconNames['${ic.fontFamily}:$hex'] ??
        ((ic.fontFamily == null || ic.fontFamily == 'MaterialIcons') ? _iconNames[hex] : null) ??
        'U+$hex/${ic.fontFamily ?? '?'}';
    out.add((ro.localToGlobal(Offset.zero) & ro.size, name));
  }
  return out;
}

String _short(String s, int max) =>
    s.length <= max ? s : '${s.substring(0, max)}…(+${s.length - max})';

String _roles(_N n) {
  final f = <String>[];
  if (n.flag(SemanticsFlag.isTextField)) f.add('field');
  if (n.flag(SemanticsFlag.isButton)) f.add('btn');
  if (n.flag(SemanticsFlag.isLink)) f.add('link');
  if (n.flag(SemanticsFlag.isHeader)) f.add('header');
  if (n.flag(SemanticsFlag.isSlider)) f.add('slider');
  if (n.flag(SemanticsFlag.isImage)) f.add('img');
  if (n.flag(SemanticsFlag.hasCheckedState)) {
    f.add(n.flag(SemanticsFlag.isChecked) ? 'checked' : 'unchecked');
  }
  if (n.flag(SemanticsFlag.hasToggledState)) {
    f.add(n.flag(SemanticsFlag.isToggled) ? 'on' : 'off');
  }
  if (n.flag(SemanticsFlag.hasSelectedState) &&
      n.flag(SemanticsFlag.isSelected)) {
    f.add('selected');
  }
  if (n.flag(SemanticsFlag.hasExpandedState)) {
    f.add(n.flag(SemanticsFlag.isExpanded) ? 'expanded' : 'collapsed');
  }
  if (n.flag(SemanticsFlag.isFocused)) f.add('FOCUSED');
  if (n.flag(SemanticsFlag.hasEnabledState) &&
      !n.flag(SemanticsFlag.isEnabled)) {
    f.add('disabled');
  }
  if (f.isEmpty) f.add(n.tappable ? 'tappable' : 'text');
  if (n.tappable && n.label.isEmpty && n.value.isEmpty) f.add('NO-TEXT');
  return f.join(',');
}

String _line(_N n, List<(Rect, String)> icons, {int max = 90}) {
  final b = StringBuffer('#${n.id} [${_roles(n)}]');
  if (n.label.isNotEmpty) b.write(' "${_short(n.label, max)}"');
  if (n.value.isNotEmpty) b.write(' value="${_short(n.value, max)}"');
  if (n.hint.isNotEmpty) b.write(' hint="${_short(n.hint, 60)}"');
  if (n.tooltip.isNotEmpty) b.write(' (tooltip-on-hover="${_short(n.tooltip, 60)}")');
  if (n.tappable) {
    final ic = <String>[
      for (final (r, name) in icons)
        if (n.rect.inflate(2).contains(r.center)) name,
    ];
    if (ic.isNotEmpty) b.write(' icon=${ic.take(3).join('+')}');
  }
  final r = n.rect;
  b.write(' @${r.left.round()},${r.top.round()} ${r.width.round()}x${r.height.round()}');
  return b.toString();
}

String _dump({String mode = 'compact', String? filter, int cap = 140}) {
  final nodes = _collect();
  final icons = _icons();
  final focused = nodes.where((n) => n.flag(SemanticsFlag.isFocused)).toList();
  final b = StringBuffer();
  b.writeln(
    '== screen ${_screen.width.round()}x${_screen.height.round()} | nodes ${nodes.length}'
    ' | focused: ${focused.isEmpty ? '-' : _line(focused.first, icons, max: 40)}'
    '${_errors > 0 ? ' | app errors so far: $_errors' : ''}',
  );
  var shown = 0, skippedLong = 0;
  for (final n in nodes) {
    final text = '${n.label} ${n.value} ${n.hint} ${n.tooltip}';
    if (filter != null && filter.isNotEmpty && !text.contains(filter)) continue;
    final long = n.label.length > 120 && !n.tappable;
    if (mode == 'compact') {
      final interesting = n.tappable ||
          n.flag(SemanticsFlag.isHeader) ||
          n.flag(SemanticsFlag.isTextField) ||
          (n.label.isNotEmpty && n.label.length <= 120);
      if (!interesting) {
        if (long) skippedLong++;
        continue;
      }
    }
    if (shown >= cap) {
      b.writeln('… (${nodes.length - shown} more; use dump with a filter)');
      break;
    }
    b.writeln(_line(n, icons, max: mode == 'text' ? 220 : 90));
    shown++;
  }
  if (skippedLong > 0) {
    b.writeln('(+$skippedLong long text blocks, e.g. book text — "dump text" shows them)');
  }
  return b.toString();
}

// ------------------------------------------------------------- texts diff

Set<String> _allTexts({int maxLen = 160}) {
  final s = <String>{};
  void visit(RenderObject ro) {
    if (ro is RenderParagraph) {
      final t = ro.text.toPlainText().trim();
      if (t.isNotEmpty && t.length <= maxLen) s.add(t);
    }
    ro.visitChildren(visit);
  }

  for (final v in RendererBinding.instance.renderViews) {
    visit(v);
  }
  return s;
}

List<(String, Rect)> _paragraphs() {
  final out = <(String, Rect)>[];
  final screen = Offset.zero & _screen;
  void visit(RenderObject ro) {
    if (ro is RenderParagraph && ro.attached && ro.hasSize) {
      final t = ro.text.toPlainText().trim();
      if (t.isNotEmpty) {
        final r = ro.localToGlobal(Offset.zero) & ro.size;
        if (r.overlaps(screen) && r.width > 1 && r.height > 1) out.add((t, r));
      }
    }
    ro.visitChildren(visit);
  }

  for (final v in RendererBinding.instance.renderViews) {
    visit(v);
  }
  return out;
}

String _diffTexts() {
  final now = _allTexts();
  final added = now.difference(_textsBefore).toList();
  final gone = _textsBefore.difference(now).length;
  _textsBefore = now;
  if (added.isEmpty && gone == 0) return 'NEW TEXT: (none)\n';
  final b = StringBuffer('NEW TEXT (${added.length}, gone $gone):');
  for (final t in added.take(25)) {
    b.write('\n  + ${_short(t.replaceAll('\n', ' ⏎ '), 120)}');
  }
  if (added.length > 25) b.write('\n  … +${added.length - 25}');
  return '$b\n';
}

// ------------------------------------------------------------------ input

Future<TestGesture> _mouse() async {
  if (_left != null) return _left!;
  final g = await _t.createGesture(kind: PointerDeviceKind.mouse);
  await g.addPointer(location: _mousePos, timeStamp: _now);
  _left = g;
  return g;
}

Future<void> _moveTo(Offset p) async {
  final g = await _mouse();
  final from = _mousePos;
  for (var i = 1; i <= 6; i++) {
    await g.moveTo(Offset.lerp(from, p, i / 6)!, timeStamp: _now);
    await _t.pump(const Duration(milliseconds: 16));
  }
  _mousePos = p;
}

Future<void> _freshMouse(Offset p) async {
  // A real mouse gets a new pointer id on every press; reusing one id breaks double-click.
  if (_left != null) {
    await _left!.removePointer(timeStamp: _now);
    _left = null;
  }
  final g = await _t.createGesture(kind: PointerDeviceKind.mouse);
  await g.addPointer(location: p, timeStamp: _now);
  _left = g;
}

Future<void> _click(Offset p, {int count = 1}) async {
  await _moveTo(p);
  for (var i = 0; i < count; i++) {
    await _freshMouse(p);
    final g = _left!;
    await g.down(p, timeStamp: _now);
    await _t.pump(const Duration(milliseconds: 40));
    await g.up(timeStamp: _now);
    await _t.pump(const Duration(milliseconds: 70));
  }
}

Future<void> _rightClick(Offset p) async {
  await _moveTo(p);
  if (_left != null) {
    await _left!.removePointer(timeStamp: _now);
    _left = null;
  }
  final g = await _t.createGesture(
    kind: PointerDeviceKind.mouse,
    buttons: kSecondaryMouseButton,
  );
  await g.addPointer(location: p, timeStamp: _now);
  await g.down(p, timeStamp: _now);
  await _t.pump(const Duration(milliseconds: 40));
  await g.up(timeStamp: _now);
  await g.removePointer(timeStamp: _now);
  await _freshMouse(p);
}

Future<void> _drag(Offset a, Offset b) async {
  await _moveTo(a);
  final g = await _mouse();
  await g.down(a, timeStamp: _now);
  for (var i = 1; i <= 20; i++) {
    await g.moveTo(Offset.lerp(a, b, i / 20)!, timeStamp: _now);
    await _t.pump(const Duration(milliseconds: 30));
  }
  await g.up(timeStamp: _now);
  _mousePos = b;
}

TestPointer? _wheelPointer;

Future<void> _wheel(Offset p, double dy) async {
  await _moveTo(p);
  var wp = _wheelPointer;
  if (wp == null) {
    wp = TestPointer(77, PointerDeviceKind.mouse, 77);
    await _t.sendEventToBinding(wp.addPointer(location: p, timeStamp: _now));
    _wheelPointer = wp;
  }
  await _t.sendEventToBinding(wp.hover(p, timeStamp: _now));
  await _t.sendEventToBinding(wp.scroll(Offset(0, dy), timeStamp: _now));
}

LogicalKeyboardKey? _key(String k) {
  switch (k) {
    case 'enter':
      return LogicalKeyboardKey.enter;
    case 'esc':
    case 'escape':
      return LogicalKeyboardKey.escape;
    case 'tab':
      return LogicalKeyboardKey.tab;
    case 'space':
      return LogicalKeyboardKey.space;
    case 'backspace':
      return LogicalKeyboardKey.backspace;
    case 'delete':
      return LogicalKeyboardKey.delete;
    case 'up':
      return LogicalKeyboardKey.arrowUp;
    case 'down':
      return LogicalKeyboardKey.arrowDown;
    case 'left':
      return LogicalKeyboardKey.arrowLeft;
    case 'right':
      return LogicalKeyboardKey.arrowRight;
    case 'home':
      return LogicalKeyboardKey.home;
    case 'end':
      return LogicalKeyboardKey.end;
    case 'pageup':
      return LogicalKeyboardKey.pageUp;
    case 'pagedown':
      return LogicalKeyboardKey.pageDown;
    case 'f1':
      return LogicalKeyboardKey.f1;
    case 'f2':
      return LogicalKeyboardKey.f2;
    case 'f3':
      return LogicalKeyboardKey.f3;
    case 'f5':
      return LogicalKeyboardKey.f5;
    case 'f11':
      return LogicalKeyboardKey.f11;
    case 'comma':
      return LogicalKeyboardKey.comma;
    case 'plus':
    case 'equal':
      return LogicalKeyboardKey.equal;
    case 'minus':
      return LogicalKeyboardKey.minus;
  }
  if (k.length == 1) {
    final c = k.toLowerCase().codeUnitAt(0);
    if ((c >= 0x61 && c <= 0x7a) || (c >= 0x30 && c <= 0x39)) {
      return LogicalKeyboardKey(c);
    }
    if (k == ',') return LogicalKeyboardKey.comma;
    if (k == '.') return LogicalKeyboardKey.period;
    if (k == '/') return LogicalKeyboardKey.slash;
    if (k == '-') return LogicalKeyboardKey.minus;
    if (k == '=') return LogicalKeyboardKey.equal;
  }
  return null;
}

Future<String> _combo(String combo) async {
  final parts = combo.toLowerCase().split('+').map((s) => s.trim()).toList();
  final mods = <LogicalKeyboardKey>[];
  LogicalKeyboardKey? main;
  for (final p in parts) {
    switch (p) {
      case 'ctrl':
      case 'control':
        mods.add(LogicalKeyboardKey.controlLeft);
      case 'shift':
        mods.add(LogicalKeyboardKey.shiftLeft);
      case 'alt':
        mods.add(LogicalKeyboardKey.altLeft);
      case 'meta':
      case 'win':
        mods.add(LogicalKeyboardKey.metaLeft);
      default:
        main = _key(p);
        if (main == null) return 'UNKNOWN KEY "$p"';
    }
  }
  for (final m in mods) {
    await _t.sendKeyDownEvent(m);
  }
  if (main != null) await _t.sendKeyEvent(main);
  for (final m in mods.reversed) {
    await _t.sendKeyUpEvent(m);
  }
  return 'key $combo';
}

EditableTextState? _focusedEditable() {
  final ctx = FocusManager.instance.primaryFocus?.context;
  if (ctx == null) return null;
  final up = ctx.findAncestorStateOfType<EditableTextState>();
  if (up != null) return up;
  EditableTextState? down;
  void visit(Element e) {
    if (down != null) return;
    if (e is StatefulElement && e.state is EditableTextState) {
      down = e.state as EditableTextState;
      return;
    }
    e.visitChildren(visit);
  }

  if (ctx is Element) visit(ctx);
  return down;
}

Future<String> _type(String text, {bool clear = false}) async {
  final st = _focusedEditable();
  if (st == null) return 'NO FOCUSED TEXT FIELD — click a field first';
  for (final ch in text.characters) {
    final v = st.textEditingValue;
    var sel = v.selection.isValid
        ? v.selection
        : TextSelection.collapsed(offset: v.text.length);
    var base = v.text;
    if (clear) {
      base = '';
      sel = const TextSelection.collapsed(offset: 0);
      clear = false;
    }
    final next = base.replaceRange(sel.start, sel.end, ch);
    st.userUpdateTextEditingValue(
      TextEditingValue(
        text: next,
        selection: TextSelection.collapsed(offset: sel.start + ch.length),
      ),
      SelectionChangedCause.keyboard,
    );
    await _t.pump(const Duration(milliseconds: 60));
  }
  return 'typed "${_short(text, 60)}" -> field now "${_short(st.textEditingValue.text, 80)}"';
}

// ----------------------------------------------------------------- targets

/// Resolves a target: {"id":N} | {"x":..,"y":..} | {"text":"..","nth":k}.
/// Text matches VISIBLE text first (label/value/hint); a tooltip-only match is reported as such.
(Offset?, String) _target(Map<String, dynamic> c) {
  if (c['x'] != null && c['y'] != null) {
    final p = Offset((c['x'] as num).toDouble(), (c['y'] as num).toDouble());
    return (p, 'point (${p.dx.round()},${p.dy.round()})');
  }
  final nodes = _collect();
  if (c['node'] != null) {
    final id = (c['node'] as num).toInt();
    _N? n;
    for (final x in nodes) {
      if (x.id == id) {
        n = x;
        break;
      }
    }
    final r = n?.rect ?? _lastRects[id];
    if (r == null) return (null, 'NO NODE #$id on screen');
    return (r.center, '#$id${n == null ? ' (last known position)' : ''} "${_short(n?.label ?? '', 40)}"');
  }
  final text = (c['text'] ?? '') as String;
  final nth = ((c['nth'] ?? 1) as num).toInt();
  List<_N> pick(bool Function(_N) f) => nodes.where(f).toList();
  final exact = pick((n) => n.label == text || n.value == text);
  final tappableContains =
      pick((n) => n.tappable && (n.label.contains(text) || n.value.contains(text) || n.hint.contains(text)));
  final contains = pick((n) => n.label.contains(text) || n.value.contains(text) || n.hint.contains(text));
  final tip = pick((n) => n.tooltip.contains(text));
  for (final (list, how) in [
    (exact, 'exact visible text'),
    (tappableContains, 'visible text (contains)'),
    (contains, 'visible text (contains, not marked tappable)'),
    (tip, 'TOOLTIP ONLY — this text is NOT visible without hovering'),
  ]) {
    if (list.length >= nth) {
      final n = list[nth - 1];
      return (
        n.rect.center,
        '#${n.id} "${_short(n.label.isEmpty ? n.tooltip : n.label, 40)}" [$how; ${list.length} match(es)]',
      );
    }
  }
  final paras = _paragraphs().where((e) => e.$1 == text).toList();
  final parasC = _paragraphs().where((e) => e.$1.contains(text)).toList();
  for (final (list, how) in [(paras, 'paragraph text (exact, not a semantics node)'), (parasC, 'paragraph text (contains, not a semantics node)')]) {
    if (list.length >= nth) {
      final e = list[nth - 1];
      return (e.$2.center, '"${_short(e.$1, 40)}" [$how; ${list.length} match(es)]');
    }
  }
  return (null, 'NOT FOUND on screen: "$text"');
}

// ----------------------------------------------------------------- shots

Future<String> _shot(String name) async {
  await _pumpFor(const Duration(milliseconds: 1500));
  File('$_dir/shots/ready_$name.txt')
    ..parent.createSync(recursive: true)
    ..writeAsStringSync(name);
  final done = File('$_dir/shots/done_$name.txt');
  final end = DateTime.now().add(const Duration(seconds: 60));
  while (!done.existsSync()) {
    if (DateTime.now().isAfter(end)) return 'shot $name: TIMEOUT (is shot_watch.sh running?)';
    await _t.pump(const Duration(milliseconds: 200));
  }
  return 'shot $name saved';
}

// --------------------------------------------------------------- dispatch

Future<String> _exec(Map<String, dynamic> c) async {
  final op = c['op'] as String;
  final quiet = c['quiet'] == true;
  String head;
  switch (op) {
    case 'dump':
      return _dump(
        mode: (c['mode'] ?? 'compact') as String,
        filter: c['filter'] as String?,
        cap: ((c['cap'] ?? 140) as num).toInt(),
      );
    case 'tap':
    case 'dbl':
    case 'right':
    case 'hover':
      final (p, desc) = _target(c);
      if (p == null) return 'FAILED: $desc\n${_dump()}';
      if (op == 'tap') await _click(p);
      if (op == 'dbl') await _click(p, count: 2);
      if (op == 'right') await _rightClick(p);
      if (op == 'hover') {
        await _moveTo(p);
        await _pumpFor(Duration(milliseconds: ((c['ms'] ?? 1800) as num).toInt()));
      }
      head = '$op $desc';
    case 'type':
      head = await _type((c['text'] ?? '') as String, clear: c['clear'] == true);
    case 'key':
      head = await _combo((c['combo'] ?? '') as String);
    case 'scroll':
      final (sp0, sdesc) = _target(c);
      final sp = sp0 ?? Offset(_screen.width / 2, _screen.height / 2);
      final times = ((c['times'] ?? 1) as num).toInt();
      final dy = ((c['dy'] ?? 120) as num).toDouble();
      for (var i = 0; i < times; i++) {
        await _wheel(sp, dy);
        await _t.pump(const Duration(milliseconds: 80));
      }
      head = 'scroll ${dy > 0 ? 'down' : 'up'} x$times at ${sp0 == null ? 'center' : sdesc}';
    case 'drag':
      final a = Offset((c['x1'] as num).toDouble(), (c['y1'] as num).toDouble());
      final b = Offset((c['x2'] as num).toDouble(), (c['y2'] as num).toDouble());
      await _drag(a, b);
      head = 'drag ${a.dx.round()},${a.dy.round()} -> ${b.dx.round()},${b.dy.round()}';
    case 'clip':
      final d = await Clipboard.getData(Clipboard.kTextPlain);
      final txt = d?.text;
      return 'CLIPBOARD (${txt?.length ?? 0} chars):\n${txt == null ? '(empty)' : _short(txt, 3000)}';
    case 'wait':
      await _pumpFor(Duration(milliseconds: ((c['ms'] ?? 1000) as num).toInt()));
      head = 'waited';
    case 'shot':
      return _shot((c['name'] ?? 'shot') as String);
    case 'resize':
      await windowManager.setSize(Size(
        ((c['w'] ?? _winW) as num).toDouble(),
        ((c['h'] ?? _winH) as num).toDouble(),
      ));
      head = 'resized';
    case 'texts':
      final f = (c['filter'] ?? '') as String;
      final all = _paragraphs().where((e) => f.isEmpty || e.$1.contains(f)).toList();
      return 'TEXTS (${all.length}):\n${all.map((e) => '  ${_short(e.$1.replaceAll('\n', ' ⏎ '), 200)} @${e.$2.left.round()},${e.$2.top.round()} ${e.$2.width.round()}x${e.$2.height.round()}').join('\n')}';
    case 'icons':
      final f = (c['filter'] ?? '') as String;
      final ics = _icons().where((e) => f.isEmpty || e.$2.contains(f)).toList();
      return 'ICONS (${ics.length}):\n${ics.map((e) => '  ${e.$2} @${e.$1.left.round()},${e.$1.top.round()} ${e.$1.width.round()}x${e.$1.height.round()}').join('\n')}';
    case 'followers':
      final b = StringBuffer();
      void v(RenderObject ro) {
        if (ro is RenderFollowerLayer) {
          final t = ro.getCurrentTransform();
          final bad = t.storage.any((x) => x.isNaN);
          b.writeln('${bad ? 'NaN ' : ''}${ro.debugCreator.toString().split('\n').first.substring(0, 0)}'
              '${(ro.debugCreator is DebugCreator) ? (ro.debugCreator as DebugCreator).element.debugGetCreatorChain(12) : ro.runtimeType}');
        }
        ro.visitChildren(v);
      }
      for (final rv in RendererBinding.instance.renderViews) {
        v(rv);
      }
      return 'FOLLOWERS:\n$b';
    case 'errors':
      return 'app errors: $_errors\n${_errorFirstLines.join('\n')}';
    case 'quit':
      return 'bye';
    default:
      return 'UNKNOWN OP "$op"';
  }
  await _settle(
    minMs: ((c['settle'] ?? 800) as num).toInt(),
    maxMs: ((c['maxSettle'] ?? 4000) as num).toInt(),
  );
  final diff = _diffTexts();
  if (quiet) return '$head\n$diff';
  return '$head\n$diff${_dump(cap: ((c['cap'] ?? 120) as num).toInt())}';
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('ux remote', timeout: Timeout.none, (tester) async {
    _t = tester;
    Directory(_dir).createSync(recursive: true);
    final prevOnError = FlutterError.onError;
    FlutterError.onError = (d) {
      _errors++;
      final first = d.exceptionAsString().split('\n').first;
      if (_errorFirstLines.length < 50) _errorFirstLines.add(first);
      _log('APP ERROR $first');
      prevOnError?.call(d);
    };
    final iconFile = File('$_dir/icon_names.json');
    if (iconFile.existsSync()) {
      _iconNames = (jsonDecode(iconFile.readAsStringSync()) as Map)
          .map((k, v) => MapEntry(k as String, v as String));
    }
    WidgetsApp.debugAllowBannerOverride = false;
    final semantics = tester.ensureSemantics();
    app.main(const <String>[]);
    final end = DateTime.now().add(const Duration(minutes: 5));
    while (find.byType(App).evaluate().isEmpty) {
      if (DateTime.now().isAfter(end)) throw StateError('App did not start');
      await tester.pump(const Duration(milliseconds: 200));
    }
    if (_tour == 'skip') {
      await Settings.setValue<String>(TourSteps.statusKey, TourSteps.skipped);
    }
    _log('paths root=${await AppPaths.getDataRootPath()} lib=${await AppPaths.getLibraryPath()} '
        'index=${await AppPaths.getIndexPath()} tour=$_tour');
    try {
      await windowManager.setSize(Size(_winW.toDouble(), _winH.toDouble()));
      await windowManager.setPosition(Offset.zero);
    } catch (e) {
      _log('resize failed: $e');
    }
    await _pumpFor(const Duration(seconds: 8));
    _textsBefore = _allTexts();
    File('$_dir/ready.txt').writeAsStringSync('ready');
    _log('READY');

    final cmdFile = File('$_dir/cmd.json');
    while (true) {
      if (!cmdFile.existsSync()) {
        await tester.pump(const Duration(milliseconds: 100));
        continue;
      }
      final raw = cmdFile.readAsStringSync();
      cmdFile.deleteSync();
      Map<String, dynamic> cmd;
      try {
        cmd = (jsonDecode(raw) as Map).cast<String, dynamic>();
      } catch (e) {
        _log('BAD CMD $raw');
        continue;
      }
      final id = '${cmd['id'] ?? DateTime.now().microsecondsSinceEpoch}';
      String out;
      try {
        out = await _exec(cmd);
      } catch (e, st) {
        out = 'HARNESS ERROR $e\n${st.toString().split('\n').take(6).join('\n')}';
      }
      final tmp = File('$_dir/out_$id.tmp')..writeAsStringSync(out);
      tmp.renameSync('$_dir/out_$id.txt');
      final c = Map.of(cmd)..remove('id');
      _log('CMD ${jsonEncode(c)} => ${out.split('\n').first}');
      if (cmd['op'] == 'quit') break;
    }
    semantics.dispose();
    File('$_dir/shots/finished.txt')
      ..parent.createSync(recursive: true)
      ..writeAsStringSync('ok');
  });
}
