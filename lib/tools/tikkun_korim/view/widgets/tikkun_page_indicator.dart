/// מחוון העמוד בסרגל של "תיקון קוראים". הועבר מ-tikkun_korim_screen.dart.
library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otzaria/tools/tikkun_korim/bloc/tikkun_korim_bloc.dart';
import 'package:otzaria/widgets/controls/action_buttons.dart';
import 'package:otzaria/widgets/text/rtl_text_field.dart';

/// מחוון העמוד — לחיצה פותחת דילוג לעמוד מסוים.
class TikkunPageIndicator extends StatefulWidget {
  final TikkunKorimState state;

  const TikkunPageIndicator({super.key, required this.state});

  @override
  State<TikkunPageIndicator> createState() => _PageIndicatorState();
}

class _PageIndicatorState extends State<TikkunPageIndicator> {
  final TextEditingController _input = TextEditingController();
  late final FocusNode _focus = FocusNode(onKeyEvent: _onKey)
    ..addListener(_onFocusChange);
  bool _editing = false;

  @override
  void dispose() {
    _input.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _startEditing(int current) {
    _input.text = '$current';
    _input.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _input.text.length,
    );
    setState(() => _editing = true);
  }

  void _onFocusChange() {
    if (!_focus.hasFocus && _editing) setState(() => _editing = false);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent ||
        event.logicalKey != LogicalKeyboardKey.escape) {
      return KeyEventResult.ignored;
    }
    setState(() => _editing = false);
    return KeyEventResult.handled;
  }

  void _jump() {
    final page = int.tryParse(_input.text.trim());
    setState(() => _editing = false);
    if (page == null) return;
    context.read<TikkunKorimBloc>().add(TikkunColumnSelected(page - 1));
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.state.columnCount;
    if (total == 0) {
      return const ActionButton.ghost(text: 'טוען...', onPressed: null);
    }
    final current = widget.state.nav.currentColumnIndex + 1;
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('עמוד'),
          const SizedBox(width: 4),
          if (_editing)
            SizedBox(
              width: 56,
              child: RtlTextField(
                controller: _input,
                focusNode: _focus,
                autofocus: true,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textAlign: TextAlign.center,
                decoration: const InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 6,
                  ),
                ),
                onSubmitted: (_) => _jump(),
              ),
            )
          else
            Tooltip(
              message: 'הזן מספר עמוד',
              child: ActionButton.ghost(
                text: '$current',
                onPressed: () => _startEditing(current),
              ),
            ),
          const SizedBox(width: 4),
          Text('מתוך $total'),
        ],
      ),
    );
  }
}
