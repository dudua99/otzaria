import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/tools/calendar/bloc/calendar_cubit.dart';
import 'package:kosher_dart/kosher_dart.dart';

CustomEvent _ev(RecurrenceType type, DateTime base, int? years) {
  final jd = JewishDate.fromDateTime(base);
  return CustomEvent(
    id: 'otzaria_1_2',
    title: 't',
    description: '',
    createdAt: base,
    baseGregorianDate: base,
    baseJewishYear: jd.getJewishYear(),
    baseJewishMonth: jd.getJewishMonth(),
    baseJewishDay: jd.getJewishDayOfMonth(),
    recurrenceType: type,
    recurringYears: years,
  );
}

void main() {
  final base = DateTime(2026, 12, 17);
  for (final type in RecurrenceType.values.where((t) => t != RecurrenceType.none)) {
    test('$type for 1 year from 17.12.2026', () {
      final e = _ev(type, base, 1);
      final next = <String>[];
      for (var d = base; d.isBefore(DateTime(2028, 1, 1)); d = d.add(const Duration(days: 1))) {
        if (e.occursOn(d)) next.add('${d.day}.${d.month}.${d.year}');
      }
      print('RR8670 $type years=1 -> ${next.length} occurrences, first ${next.take(3).toList()} last ${next.isEmpty ? '-' : next.last}');
    });
  }
}
