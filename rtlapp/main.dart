import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

const text = 'תודה רבה \u{1F44F}\u{1F3FB}\u{1F600}';
bool insidePair(String s, int o) =>
    o > 0 && o < s.length && (s.codeUnitAt(o - 1) & 0xFC00) == 0xD800 && (s.codeUnitAt(o) & 0xFC00) == 0xDC00;

void main() => runApp(const App());

class App extends StatefulWidget {
  const App({super.key});
  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final c = TextEditingController(text: text);
  final key = GlobalKey();
  @override
  void initState() {
    super.initState();
    c.addListener(() => stdout.writeln('SEL ${c.selection.baseOffset} len=${c.text.length} inside=${insidePair(c.text, c.selection.baseOffset)}'));
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 2));
      RenderEditable? re;
      void visit(RenderObject o) { if (o is RenderEditable) re = o; o.visitChildren(visit); }
      visit(key.currentContext!.findRenderObject()!);
      final box = re!;
      for (double x = 0; x < box.size.width; x += 0.5) {
        final g = box.localToGlobal(Offset(x, box.size.height / 2));
        final p = box.getPositionForPoint(g);
        if (insidePair(text, p.offset)) { stdout.writeln('TARGET ${p.offset} ${g.dx.round()} ${g.dy.round()}'); }
      }
      stdout.writeln('READY');
    });
  }
  @override
  Widget build(BuildContext context) => MaterialApp(
        home: Scaffold(
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: TextField(key: key, controller: c, autofocus: true, style: const TextStyle(fontSize: 28)),
            ),
          ),
        ),
      );
}
