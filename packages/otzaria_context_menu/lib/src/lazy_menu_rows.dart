part of 'context_menu_region.dart';

/// מעל מספר זה של פריטים בתת־תפריט, שורה רחוקה מהתצוגה נבנית כשורה מצוירת
/// בלבד, ונבנית במלואה כשהיא מתקרבת לתצוגה.
const int _kLazyRowsThreshold = 60;

/// השורות המצוירות של תת־תפריט ארוך; בונה במלואן את אלה שבטווח מסך מהתצוגה.
class _LazyMenuRows {
  _LazyMenuRows(this.eagerRows);

  /// שורות מההתחלה שנבנות מיד: התפריט נפתח בראשו.
  final int eagerRows;
  final _waiting = <_LazyMenuRowState>[];
  ScrollPosition? _position;
  bool _scheduled = false;

  void _add(_LazyMenuRowState row) {
    var i = _waiting.length;
    while (i > 0 && _waiting[i - 1].widget.index > row.widget.index) {
      i--;
    }
    _waiting.insert(i, row);
    _schedule();
  }

  void _remove(_LazyMenuRowState row) {
    _waiting.remove(row);
    if (_waiting.isEmpty) _listen(null);
  }

  void _listen(ScrollPosition? position) {
    if (identical(position, _position)) return;
    _position?.removeListener(_schedule);
    _position = position?..addListener(_schedule);
  }

  void _schedule() {
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      _reveal();
    });
  }

  void _reveal() {
    if (_waiting.isEmpty) return;
    final scrollable = Scrollable.maybeOf(_waiting.first.context);
    _listen(scrollable?.position);
    final viewport = scrollable?.context.findRenderObject();
    if (viewport is! RenderBox || !viewport.hasSize) return;
    final height = viewport.size.height;
    double? top(_LazyMenuRowState row) {
      final box = row.context.findRenderObject();
      if (box is! RenderBox || !box.hasSize || !box.attached) return null;
      return box.localToGlobal(Offset.zero, ancestor: viewport).dy;
    }

    // השורות לפי סדרן בעמודה, ולכן המיקום עולה: חיפוש בינארי לראשונה בטווח.
    var low = 0;
    var high = _waiting.length;
    while (low < high) {
      final mid = (low + high) >> 1;
      final y = top(_waiting[mid]);
      if (y != null && y < -height) {
        low = mid + 1;
      } else {
        high = mid;
      }
    }
    final near = <_LazyMenuRowState>[];
    for (var i = low; i < _waiting.length; i++) {
      final y = top(_waiting[i]);
      if (y == null || y > 2 * height) break;
      near.add(_waiting[i]);
    }
    for (final row in near) {
      row._build();
    }
  }
}

/// שורה בתת־תפריט ארוך: [placeholder] (אותו ציור ואותן מידות) עד שהיא מתקרבת
/// לתצוגה, ואז [child]. שורה שנבנתה נשארת בנויה כל עוד התפריט פתוח.
class _LazyMenuRow extends StatefulWidget {
  const _LazyMenuRow({
    required this.rows,
    required this.index,
    required this.placeholder,
    required this.child,
  });

  final _LazyMenuRows rows;
  final int index;
  final Widget placeholder;
  final Widget child;

  @override
  State<_LazyMenuRow> createState() => _LazyMenuRowState();
}

class _LazyMenuRowState extends State<_LazyMenuRow> {
  late bool _built = widget.index < widget.rows.eagerRows;

  @override
  void initState() {
    super.initState();
    if (!_built) widget.rows._add(this);
  }

  @override
  void didUpdateWidget(_LazyMenuRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_built || identical(oldWidget.rows, widget.rows)) return;
    oldWidget.rows._remove(this);
    widget.rows._add(this);
  }

  @override
  void dispose() {
    if (!_built) widget.rows._remove(this);
    super.dispose();
  }

  void _build() {
    if (_built || !mounted) return;
    widget.rows._remove(this);
    setState(() => _built = true);
  }

  @override
  Widget build(BuildContext context) =>
      _built ? widget.child : widget.placeholder;
}
