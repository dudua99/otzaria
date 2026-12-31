part of 'talmud_daf_pager.dart';

extension _DafPagerContextMenu on TalmudDafPagerState {
  DafMenuTarget _menuTarget((int, DafHit)? found) {
    final page = found == null ? null : _cache.peek(found.$1);
    if (found == null || page == null) {
      return (
        selection: selection,
        sources: const [],
        word: null,
        sourceWord: null,
      );
    }
    final hit = found.$2;
    // בלי בחירה, הקליק הימני מציב סמן כדי שמקור הנקודה יאומת כמו בלחיצה.
    if (!selection.hasSelection) {
      selection.begin(found.$1, hit.element, hit.offset);
      _menuMark = hit.isMark ? found : null;
    }
    final element = page.page.elements[hit.element];
    final text = element.text;
    final at = hit.offset.clamp(0, text.length);
    final range = wordRanges(
      text,
    ).where((w) => w.$1 <= at && at <= w.$2).firstOrNull;
    final word = range == null
        ? ''
        : dafCopiedText(dafTextWithoutMarks(element, range.$1, range.$2));
    final source = hit.source;
    final hasSource = source != null && source.ref.isNotEmpty;
    return (
      selection: selection,
      sources: [if (hasSource) source],
      word: word.isEmpty ? null : word,
      // ריצה שהדפוס בה שונה מהמקור: אין התאמה בין מילה למילה.
      sourceWord: hasSource && !(hit.runSource?.differs ?? false)
          ? hit.sourceWord
          : null,
    );
  }

  Future<bool> _prepareMenu(DafSelectionHost host, Offset position) async {
    final request = ++_menuRequest;
    final pointer = _hit(position);
    final target = _menuTarget(pointer);
    final revision = _sourceRevision;
    final ready = await host.prepareContextMenu(target.selection);
    if (!ready ||
        !mounted ||
        request != _menuRequest ||
        revision != _sourceRevision ||
        !identical(selection, target.selection)) {
      return false;
    }
    var sources = target.sources;
    if (widget.requireCoveredSources) {
      sources = const [];
      if (pointer != null && (pointer.$2.isOverText || pointer.$2.isMark)) {
        try {
          sources = await _selectedSources(pointer: pointer);
        } catch (_) {
          // תפריט כללי נשאר זמין גם כשאין מקור מאומת לנקודה.
        }
      }
    }
    if (!mounted ||
        request != _menuRequest ||
        revision != _sourceRevision ||
        !identical(selection, target.selection)) {
      return false;
    }
    _preparedMenuTarget = (
      selection: target.selection,
      sources: sources,
      word: target.word,
      sourceWord: sources.isEmpty ? null : target.sourceWord,
    );
    return true;
  }

  MouseCursor _cursorAt((int, DafHit)? hit) {
    if (hit == null || !hit.$2.isOverText) return MouseCursor.defer;
    if (_targetOf(hit.$2) != null) return SystemMouseCursors.click;
    return _isSelectable(hit) ? SystemMouseCursors.text : MouseCursor.defer;
  }

  Widget _menuArea(Widget scene) {
    final host = widget.selectionHost;
    final area = ValueListenableBuilder<MouseCursor>(
      valueListenable: _cursor,
      builder: (context, cursor, child) => MouseRegion(
        cursor: cursor,
        onHover: (e) {
          final hit = _hit(e.position, unstreamed: true);
          _cursor.value = _cursorAt(hit);
          _hoverNotes(hit, e.position);
        },
        onExit: (e) {
          _cursor.value = MouseCursor.defer;
          _hoverNotes(null, e.position);
        },
        child: Listener(
          onPointerDown: (e) => _hoverNotes(null, e.position),
          child: child,
        ),
      ),
      child: scene,
    );
    if (host == null) return area;
    return AppContextMenuRegion(
      key: _menuRegion,
      openOnLongPress: false,
      prepareMenu: (position) => _prepareMenu(host, position),
      menuBuilder: (context, position) {
        final target = _preparedMenuTarget;
        _preparedMenuTarget = null;
        return target == null
            ? const []
            : host.contextMenu(context, position, target);
      },
      child: area,
    );
  }

  /// מדווח על ההערות שתחת הסמן כשהן משתנות; יעד קודם להערה, כמו בלחיצה.
  void _hoverNotes((int, DafHit)? hit, Offset global) {
    final highlights = widget.highlights;
    final report = highlights?.onNoteHover;
    if (report == null || (_hoveredNotes.isEmpty && !highlights!.hasNotes)) {
      return;
    }
    _hoverGlobal = global;
    final page = hit == null ? null : _cache.peek(hit.$1);
    final ids =
        page == null ||
            !hit!.$2.isOverText ||
            hit.$2.isMark ||
            _targetOf(hit.$2) != null
        ? const <String>[]
        : highlights!.noteIdsAt(page.page, hit.$2);
    if (listEquals(ids, _hoveredNotes)) return;
    _hoveredNotes = ids;
    report(ids, global);
  }
}
