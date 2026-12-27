import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/services/plugin_protocol_registration_service.dart';
import 'package:path/path.dart' as p;

/// רישום הפרוטוקול רץ בכל הפעלה בלינוקס (main.dart, שתי שניות אחרי החשיפה).
/// בהתקנה בלי קובץ desktop של המערכת (החבילה המלאה, בנייה עצמית) כל הפעלה
/// כתבה מחדש את otzaria.desktop עם fsync והריצה שש פקודות מערכת
/// (which + update-desktop-database, ופעמיים which + xdg-mime) — כ-100 ms
/// וכ-45 ms CPU של תהליכי בן, גם כששום דבר לא השתנה.
void main() {
  late Directory home;
  late List<String> commands;
  late PluginProtocolRegistrationService service;

  setUp(() {
    if (!Platform.isLinux) return;
    home = Directory.systemTemp.createTempSync('otz_proto_home_');
    commands = [];
    service = PluginProtocolRegistrationService(
      environment: {
        'HOME': home.path,
        'XDG_DATA_DIRS': p.join(home.path, 'none'),
      },
      runCommand: (executable, arguments) async {
        commands.add([executable, ...arguments].join(' '));
        // מדמים את מה שהכלים האמיתיים משאירים על הדיסק.
        if (executable == 'update-mime-database') {
          File(
            p.join(
              arguments.single,
              '${PluginProtocolRegistrationService.pluginMimeType}.xml',
            ),
          ).createSync(recursive: true);
        } else if (executable == 'update-desktop-database') {
          File(p.join(arguments.single, 'mimeinfo.cache')).writeAsStringSync(
            '[MIME Cache]\nx-scheme-handler/otzaria=otzaria.desktop;\n',
          );
        } else if (executable == 'xdg-mime') {
          final list = File(p.join(home.path, '.config', 'mimeapps.list'));
          final lines = list.existsSync()
              ? list.readAsLinesSync().skip(1).toList()
              : <String>[];
          lines
            ..removeWhere((line) => line.startsWith('${arguments[2]}='))
            ..add('${arguments[2]}=${arguments[1]};');
          list
            ..createSync(recursive: true)
            ..writeAsStringSync(
              ['[Default Applications]', ...lines].join('\n'),
            );
        }
        return ProcessResult(0, 0, '', '');
      },
    );
  });

  tearDown(() {
    if (!Platform.isLinux) return;
    home.deleteSync(recursive: true);
  });

  File desktopFile() => File(
    p.join(
      home.path,
      '.local',
      'share',
      'applications',
      PluginProtocolRegistrationService.desktopFileName,
    ),
  );

  test('הפעלה ראשונה רושמת הכול', () async {
    await service.ensureRegistered();

    expect(desktopFile().existsSync(), isTrue);
    expect(commands.where((c) => !c.startsWith('which ')), [
      startsWith('update-mime-database '),
      startsWith('update-desktop-database '),
      'xdg-mime default otzaria.desktop x-scheme-handler/otzaria',
      'xdg-mime default otzaria.desktop application/x-otzaria-plugin',
    ]);
  }, skip: !Platform.isLinux);

  test('הפעלה חוזרת בלי שינוי אינה מריצה פקודות ואינה כותבת', () async {
    await service.ensureRegistered();
    final written = desktopFile().lastModifiedSync();
    commands.clear();
    // מערכת קבצים עם דיוק שנייה לא הייתה מבחינה בכתיבה חוזרת.
    await Future<void>.delayed(const Duration(milliseconds: 1100));

    await service.ensureRegistered();

    expect(commands, isEmpty);
    expect(desktopFile().lastModifiedSync(), written);
  }, skip: !Platform.isLinux);

  test('ברירת מחדל שנמחקה נרשמת שוב, בלי לכתוב את קובץ ה-desktop', () async {
    await service.ensureRegistered();
    File(p.join(home.path, '.config', 'mimeapps.list')).deleteSync();
    commands.clear();

    await service.ensureRegistered();

    expect(commands.where((c) => !c.startsWith('which ')), [
      'xdg-mime default otzaria.desktop x-scheme-handler/otzaria',
      'xdg-mime default otzaria.desktop application/x-otzaria-plugin',
    ]);
  }, skip: !Platform.isLinux);

  test('קובץ desktop של גרסה קודמת נכתב ונרשם מחדש', () async {
    await service.ensureRegistered();
    // גרסאות עד 0.10.4 כתבו את השם העברי בלבד.
    desktopFile().writeAsStringSync(
      desktopFile().readAsStringSync().replaceFirst(
        'Name=Otzaria\nName[he]=',
        'Name=',
      ),
    );
    commands.clear();

    await service.ensureRegistered();

    expect(desktopFile().readAsStringSync(), contains('Name=Otzaria\n'));
    expect(commands.where((c) => !c.startsWith('which ')), [
      startsWith('update-desktop-database '),
      'xdg-mime default otzaria.desktop x-scheme-handler/otzaria',
      'xdg-mime default otzaria.desktop application/x-otzaria-plugin',
    ]);
  }, skip: !Platform.isLinux);

  test('mimeinfo.cache בלי otzaria.desktop נבנה מחדש', () async {
    await service.ensureRegistered();
    // ריצה שנקטעה אחרי כתיבת הקובץ, כשהמטמון של אפליקציות אחרות כבר קיים.
    File(
      p.join(desktopFile().parent.path, 'mimeinfo.cache'),
    ).writeAsStringSync('[MIME Cache]\ntext/plain=other.desktop;\n');
    commands.clear();

    await service.ensureRegistered();

    expect(commands.where((c) => !c.startsWith('which ')), [
      startsWith('update-desktop-database '),
    ]);
  }, skip: !Platform.isLinux);

  test('isDefaultLinuxHandlerIn', () {
    const ours =
        '[Default Applications]\n'
        'x-scheme-handler/otzaria=otzaria.desktop;\n'
        'application/x-otzaria-plugin=otzaria.desktop;other.desktop;\n';
    expect(
      PluginProtocolRegistrationService.isDefaultLinuxHandlerIn(ours),
      isTrue,
    );
    expect(
      PluginProtocolRegistrationService.isDefaultLinuxHandlerIn(
        ours.replaceFirst('plugin=otzaria.desktop;', 'plugin=other.desktop;'),
      ),
      isFalse,
    );
    expect(
      PluginProtocolRegistrationService.isDefaultLinuxHandlerIn(
        ours.replaceFirst('[Default Applications]', '[Added Associations]'),
      ),
      isFalse,
    );
    expect(
      PluginProtocolRegistrationService.isDefaultLinuxHandlerIn(''),
      isFalse,
    );
  });
}
