// LOCAL TEST ONLY - never commit.
import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';

int _maxBuild = 0, _maxRaster = 0, _frames = 0;
final _b = <int>[];

void registerLocalProbe() {
  Future<void>.delayed(const Duration(seconds: 1), () {
    SchedulerBinding.instance.addTimingsCallback((t) {
      for (final f in t) {
        _frames++;
        final b = f.buildDuration.inMilliseconds, r = f.rasterDuration.inMilliseconds;
        _b.add(f.buildDuration.inMicroseconds);
        if (b > _maxBuild) _maxBuild = b;
        if (r > _maxRaster) _maxRaster = r;
      }
    });
  });
  registerExtension('ext.probe.q', (_, p) async {
    final what = p['what'] ?? 'menu', arg = p['arg'] ?? '';
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final out = <String>[];
    var n = 0;
    String box(Element e) {
      final r = e.renderObject;
      if (r is! RenderBox || !r.hasSize || !r.attached) return '0,0,0,0';
      final o = r.localToGlobal(Offset.zero);
      return '${o.dx.round()},${o.dy.round()},${r.size.width.round()},${r.size.height.round()}';
    }

    String textOf(Element e) {
      var t = '';
      void q(Element c) {
        final w = c.widget;
        if (t.isEmpty && w is RichText && w.text.toPlainText().trim().length > 1) t = w.text.toPlainText();
        if (t.isEmpty) c.visitChildren(q);
      }

      e.visitChildren(q);
      return t;
    }

    void v(Element e) {
      final w = e.widget;
      if (what == 'text' && w is Text && (w.data ?? '').trim().startsWith(arg)) out.add('${w.data}@${box(e)}');
      if (what == 'para' && w is RichText && w.text.toPlainText().replaceAll(RegExp('[\u0591-\u05C7]'), '').contains(arg)) out.add('@${box(e)}');
      if (what == 'menu' && w is MenuItemButton) n++;
      if (what == 'menu' && e is StatefulElement && e.state is ScrollableState) {
        final s = (e.state as ScrollableState).position;
        if (s.hasContentDimensions && s.maxScrollExtent > 2000 && s.maxScrollExtent < 1e6) {
          var inMenu = false;
          e.visitAncestorElements((a) {
            final t = '${a.widget.runtimeType}';
            if (t.contains('MenuPanel') || t.contains('_Submenu')) inMenu = true;
            return !inMenu;
          });
          if (inMenu) out.add('max=${s.maxScrollExtent.toStringAsFixed(1)} px=${s.pixels.toStringAsFixed(1)} panel=${box(e)}');
        }
      }
      if (what == 'rows' && w is MenuItemButton) {
        final b = box(e), y = int.parse(b.split(',')[1]);
        if (y > 0 && y < 900 && !b.endsWith('0,0')) out.add('${textOf(e)}@$b');
      }
      e.visitChildren(v);
    }

    void send(PointerEvent e) => GestureBinding.instance.handlePointerEvent(e);
    final xy = arg.split(',').map((s) => double.tryParse(s) ?? 0).toList();
    ui.Offset at() => ui.Offset(xy[0], xy[1]);
    const m = PointerDeviceKind.mouse;
    switch (what) {
      case 'hover':
        send(PointerHoverEvent(viewId: view.viewId, kind: m, position: at() - const ui.Offset(3, 0)));
        send(PointerHoverEvent(viewId: view.viewId, kind: m, position: at()));
      case 'tap' || 'rtap':
        final b = what == 'tap' ? kPrimaryButton : kSecondaryButton;
        send(PointerHoverEvent(viewId: view.viewId, kind: m, position: at()));
        send(PointerDownEvent(viewId: view.viewId, kind: m, position: at(), buttons: b, pointer: 77));
        await Future<void>.delayed(const Duration(milliseconds: 60));
        send(PointerUpEvent(viewId: view.viewId, kind: m, position: at(), pointer: 77));
      case 'wheel':
        send(PointerScrollEvent(viewId: view.viewId, kind: m, position: at(), scrollDelta: ui.Offset(0, xy[2])));
      case 'scroll':
        // 60 wheel steps, one per frame, over the point
        for (var i = 0; i < 60; i++) {
          send(PointerScrollEvent(viewId: view.viewId, kind: m, position: at(), scrollDelta: ui.Offset(0, xy[2])));
          await SchedulerBinding.instance.endOfFrame.timeout(const Duration(milliseconds: 500), onTimeout: () {});
        }
        out.add('ok');
      case 'reset':
        _maxBuild = _maxRaster = _frames = 0;
        _b.clear();
      case 'stat':
        final l = [..._b]..sort();
        String q(double x) => l.isEmpty ? '-' : (l[((l.length - 1) * x).round()] / 1000).toStringAsFixed(1);
        out.add('build ms: sum=${(l.fold<int>(0, (a, c) => a + c) / 1000).round()} p50=${q(.5)} p90=${q(.9)} over16=${l.where((c) => c > 16000).length} maxBuild=$_maxBuild maxRaster=$_maxRaster frames=$_frames rss=${ProcessInfo.currentRss >> 20}MB sem=${WidgetsBinding.instance.semanticsEnabled} size=${view.physicalSize} dpr=${view.devicePixelRatio}');
      case 'shot':
        final rv = RendererBinding.instance.renderViews.first;
        // ignore: invalid_use_of_protected_member
        final img = await (rv.debugLayer! as OffsetLayer).toImage(ui.Offset.zero & view.physicalSize);
        final png = await img.toByteData(format: ui.ImageByteFormat.png);
        File(arg).writeAsBytesSync(png!.buffer.asUint8List());
        out.add('${img.width}x${img.height} ${png.lengthInBytes}');
      default:
        WidgetsBinding.instance.rootElement!.visitChildren(v);
    }
    final head = what == 'menu' ? 'rows=$n sem=${WidgetsBinding.instance.semanticsEnabled} ' : what == 'rows' ? '${out.length}: ' : '';
    final list = what == 'rows' && out.length > 4 ? [...out.take(2), '...', ...out.skip(out.length - 2)] : out;
    return ServiceExtensionResponse.result(jsonEncode({'data': head + list.join(' | ')}));
  });
}
