import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/core/user_state/user_state_database.dart';
import 'package:otzaria/core/user_state/user_state_slot.dart';
import 'package:otzaria/core/user_state/window_session_store.dart';
import 'package:otzaria/core/windowing/runner_window_channel.dart';
import 'package:otzaria/models/books.dart';
import 'package:otzaria/settings/engine/app_settings_store.dart';
import 'package:otzaria/tabs/models/text_tab.dart';
import 'package:otzaria/tabs/tabs_repository.dart';
import 'package:path/path.dart' as p;

import '../helpers/memory_settings_cache.dart';

/// יציאה מהחלון (inactive, ואחריו hidden במזעור) שולחת SaveTabs, שמקודד
/// וכותב את כל הכרטיסיות. כשלא השתנה דבר מאז הכתיבה הקודמת, השורה במסד
/// אינה נכתבת שוב. שינוי אמיתי — מיקום בספר או הכרטיסייה הפעילה — נכתב מיד.
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Settings.init(cacheProvider: MemorySettingsCache());
  });

  test('שמירת כרטיסיות זהות אינה כותבת את השורה שוב', () async {
    final tempDir = await Directory.systemTemp.createTemp('tabs_unchanged_');
    RunnerWindowChannel.debugSupportedOverride = false;
    final database = UserStateDatabase.openAt(
      p.join(tempDir.path, 'user_state.db'),
    );
    addTearDown(() async {
      database.close();
      RunnerWindowChannel.debugSupportedOverride = null;
      await tempDir.delete(recursive: true);
    });
    final repository = TabsRepository(
      sessions: WindowSessionStore(database: database),
    );
    final tabs = [
      for (var i = 0; i < 30; i++)
        TextBookTab(
          book: TextBook(title: 'ספר $i'),
          index: i * 10,
        ),
    ];
    addTearDown(() {
      for (final tab in tabs) {
        tab.dispose();
      }
    });

    Future<int> updatedAt() async {
      final db = await database.database;
      return db.select(
            'SELECT updated_at FROM window_sessions WHERE slot = ?',
            [UserStateSlot.main],
          ).single['updated_at']
          as int;
    }

    Future<void> later() =>
        Future<void>.delayed(const Duration(milliseconds: 5));

    await repository.saveTabs(tabs, 3);
    final first = await updatedAt();

    // שתי יציאות מהחלון בלי שום תזוזה.
    await later();
    await repository.saveTabs(tabs, 3);
    await later();
    await repository.saveTabs(tabs, 3);
    expect(await updatedAt(), first, reason: 'אין מה לכתוב');

    // הכרטיסייה הפעילה השתנתה — נכתב.
    await later();
    await repository.saveTabs(tabs, 4);
    final afterIndex = await updatedAt();
    expect(afterIndex, greaterThan(first));
    expect(
      (await WindowSessionStore(database: database).load(UserStateSlot.main))!
          .currentIndex,
      4,
    );

    // מיקום בספר השתנה — נכתב.
    await later();
    final scrolled = TextBookTab(book: TextBook(title: 'ספר 7'), index: 77);
    addTearDown(scrolled.dispose);
    await repository.saveTabs([...tabs]..[7] = scrolled, 4);
    expect(await updatedAt(), greaterThan(afterIndex));
    final reloaded = repository.loadTabs();
    addTearDown(() {
      for (final tab in reloaded) {
        tab.dispose();
      }
    });
    expect((reloaded[7] as TextBookTab).index, 77);
  });
}
