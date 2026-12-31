import 'dart:convert';

import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_test/flutter_test.dart';
import 'package:googleapis_auth/googleapis_auth.dart' as auth;
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kosher_dart/kosher_dart.dart';
import 'package:otzaria/tools/calendar/models/calendar_event.dart';
import 'package:otzaria/tools/calendar/repository/google_calendar_repository.dart';
import 'package:otzaria/tools/calendar/services/google_calendar_service.dart';

class _Google extends GoogleCalendarService {
  _Google(this.handler);
  final MockClientHandler handler;
  @override
  Future<GoogleCalendarApiClient?> getApiClient({
    bool interactive = false,
  }) async => GoogleCalendarApiClient(
    client: auth.authenticatedClient(
      MockClient(handler),
      auth.AccessCredentials(
        auth.AccessToken(
          'Bearer',
          't',
          DateTime.now().toUtc().add(const Duration(hours: 1)),
        ),
        null,
        const [],
      ),
    ),
  );
}

http.Response _json(Object body) => http.Response(
  jsonEncode(body),
  200,
  headers: {'content-type': 'application/json; charset=utf-8'},
);

String _d(DateTime d) => d.toIso8601String().substring(0, 10);

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

void main() {
  final now = DateTime.now();
  final today = _day(now);
  // אירוע שבועי שהמופע הראשון שלו עבר לפני שבועיים, והועלה ל-Google.
  final base = today.subtract(const Duration(days: 14));
  final jd = JewishDate.fromDateTime(base);
  CustomEvent local({DateTime? at, String googleId = 'series'}) {
    final b = at ?? base;
    final j = JewishDate.fromDateTime(b);
    return CustomEvent(
      id: 'otzaria_local_1',
      title: 'שיעור',
      description: '',
      createdAt: base,
      baseGregorianDate: b,
      baseJewishYear: j.getJewishYear(),
      baseJewishMonth: j.getJewishMonth(),
      baseJewishDay: j.getJewishDayOfMonth(),
      recurrenceType: RecurrenceType.weekly,
      googleEventId: googleId,
      eventTime: const TimeOfDay(hour: 20, minute: 0),
    );
  }

  final master = {
    'id': 'series',
    'status': 'confirmed',
    'summary': 'שיעור',
    'start': {'date': _d(base)},
    'end': {'date': _d(base.add(const Duration(days: 1)))},
    'recurrence': ['RRULE:FREQ=WEEKLY'],
    'extendedProperties': {
      'private': {'otzaria_event_id': 'otzaria_local_1'},
    },
  };
  // Google מחזיר עם singleEvents=true רק מופעים בטווח, עם המאפיין הפרטי של האב.
  List<Map<String, Object?>> instances(DateTime from, DateTime to) => [
    for (
      var d = base;
      !d.isAfter(to);
      d = d.add(const Duration(days: 7))
    )
      if (!d.isBefore(from))
        {
          ...master,
          'id': 'series_${_d(d).replaceAll('-', '')}',
          'recurringEventId': 'series',
          'recurrence': null,
          'start': {'date': _d(d)},
          'end': {'date': _d(d.add(const Duration(days: 1)))},
        },
  ];

  final timeMin = now.subtract(const Duration(days: 60));
  final timeMax = now.add(const Duration(days: 365));
  Future<http.Response> handler(http.Request request) async {
    final path = request.url.path;
    if (path.contains('calendarList')) return _json({'items': []});
    if (path.endsWith('/events/series')) return _json(master);
    if (request.url.queryParameters['singleEvents'] == 'false') {
      return _json({
        'items': [master],
      });
    }
    return _json({'items': instances(_day(timeMin), _day(timeMax))});
  }

  Future<List<CustomEvent>?> sync(List<CustomEvent> existing) {
    final repository = GoogleCalendarRepository(_Google(handler));
    return Function.apply(repository.fetchEvents, const [], {
          #existingEvents: () => existing,
          #calendarIds: () => ['primary'],
          #timeMin: timeMin,
          #timeMax: timeMax,
          #interactive: false,
          if (true) #canContinue: () => true,
        })
        as Future<List<CustomEvent>?>;
  }

  test('#8670: מופעים של סדרה שהועלתה אינם מזיזים את האירוע החוזר', () async {
    final synced = (await sync([local()]))!;
    final event = synced.single;
    expect(_day(event.baseGregorianDate), base, reason: 'base moved');
    expect(event.occursOn(today) || event.occursOn(base.add(const Duration(days: 14))), isTrue);
    expect(event.occursOn(today.add(const Duration(days: 7)).subtract(Duration(days: today.difference(base).inDays % 7))) , isTrue);
  });

  test('#8670: אירוע שכבר נפגע (בסיס במופע האחרון) חוזר לתאריך האב', () async {
    final last = instances(_day(timeMin), _day(timeMax)).last;
    final damagedAt = DateTime.parse((last['start'] as Map)['date'] as String);
    final synced = (await sync([
      local(at: damagedAt, googleId: last['id'] as String),
    ]))!;
    final event = synced.single;
    expect(_day(event.baseGregorianDate), base);
    expect(event.googleEventId, 'series');
    expect(jd.getJewishDayOfMonth(), event.baseJewishDay);
  });
}
