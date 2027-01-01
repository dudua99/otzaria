import 'package:flutter/widgets.dart';

/// כלי מדידה (speed69, לא לשילוב): בניות של רכיבים שכבר היו על המסך
/// (builtOnce) לעומת רכיבים חדשים, בזמן פתיחת תפריט.
class MenuProbe {
  final old = <String, int>{};
  final fresh = <String, int>{};
  final order = <String>[];

  final _seen = Expando<bool>();

  void start() {
    old.clear();
    fresh.clear();
    order.clear();
    void mark(Element e) {
      _seen[e] = true;
      e.visitChildren(mark);
    }

    final root = WidgetsBinding.instance.rootElement;
    if (root != null) mark(root);
    debugOnRebuildDirtyWidget = (e, _) {
      final builtOnce = _seen[e] ?? false;
      final k = e.widget.runtimeType.toString();
      if (builtOnce && order.length < 25) order.add(e.toStringShort());
      final m = builtOnce ? old : fresh;
      m[k] = (m[k] ?? 0) + 1;
    };
  }

  String stop(String label) {
    debugOnRebuildDirtyWidget = null;
    int sum(Map<String, int> m) => m.values.fold(0, (a, b) => a + b);
    String top(Map<String, int> m, int n) =>
        (m.entries.toList()..sort((a, b) => b.value - a.value))
            .take(n)
            .map((e) => '${e.key}=${e.value}')
            .join(', ');
    final s =
        'PROBE $label old=${sum(old)} new=${sum(fresh)}\n   OLD: ${top(old, 40)}\n   NEW: ${top(fresh, 12)}\n   ORDER: ${order.join(' > ')}';
    // ignore: avoid_print
    print(s);
    return s;
  }
}
