import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:otzaria/plugins/models/plugin_manifest.dart';
import 'package:otzaria/plugins/view/plugin_install_screen.dart';
import 'package:otzaria/widgets/feedback/app_info_banner.dart';
// ignore: depend_on_referenced_packages
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/url_launcher_platform_interface.dart';
// ignore: depend_on_referenced_packages
import 'package:url_launcher_platform_interface/link.dart';

/// קולט את הכתובות שנשלחו לדפדפן, במקום לפתוח אותן באמת.
class _RecordingUrlLauncher extends UrlLauncherPlatform
    with MockPlatformInterfaceMixin {
  final List<String> launched = [];
  final List<PreferredLaunchMode> modes = [];

  @override
  Future<bool> canLaunch(String url) async => true;

  @override
  Future<bool> launchUrl(String url, LaunchOptions options) async {
    launched.add(url);
    modes.add(options.mode);
    return true;
  }

  @override
  LinkDelegate? get linkDelegate => null;
}

const _disclaimerTitle = 'לתשומת ליבכם!';

/// נוסח ההודעה מ-issue #7673, מילה במילה.
const _disclaimerParagraphs = [
  'התוספים מפותחים על ידי מפתחים עצמאיים ואינם חלק רשמי מתוכנת אוצריא.',
  'התקנה מרובה של תוספים עלולה להכביד על התוכנה, ליצור התנגשויות בין תוספים ולפגוע בחוויית השימוש.',
  'מומלץ להתקין רק תוספים הנחוצים לכם ולהסיר תוספים שאינם בשימוש.',
  'בכל תקלה הנובעת מתוסף, יש לפנות למפתח התוסף. התקנת התוספים והשימוש בהם הם באחריות המשתמש.',
];

PluginManifest _manifest({
  String homepage = 'https://example.com/my-plugin',
  String author = 'ישראל ישראלי',
  List<String> permissions = const [],
}) => PluginManifest(
  schemaVersion: 1,
  id: 'test.disclaimer',
  name: 'תוסף בדיקה',
  version: '1.2.0',
  description: 'תיאור',
  author: author,
  homepage: homepage,
  entrypoint: 'index.html',
  minAppVersion: '1.0.0',
  sdkVersion: '1.0.0',
  permissions: permissions,
  networkEnabled: false,
  networkAllowlist: const [],
  toolTabTitle: 'Tab',
  toolTabOrder: 0,
  defaultPinned: true,
  publishedDataTypes: const [],
);

/// פותח את המסך כדיאלוג, כמו המארח. [onConfirm]/[onCancel] מסופקים כדי
/// שלא יידרש בלוק — זה גם המסלול של התקנת תוסף פיתוח.
Future<void> _open(
  WidgetTester tester,
  PluginManifest manifest, {
  String? previousVersion,
  Map<String, bool> previousGrantedPermissions = const {},
}) async {
  tester.view.physicalSize = const Size(1400, 1600);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (ctx) => Scaffold(
          body: ElevatedButton(
            onPressed: () => showDialog<bool>(
              context: ctx,
              builder: (_) => PluginInstallScreen(
                manifest: manifest,
                tempDirPath: '',
                previousVersion: previousVersion,
                previousGrantedPermissions: previousGrantedPermissions,
                onConfirm: (_) {},
                onCancel: () {},
              ),
            ),
            child: const Text('פתח'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('פתח'));
  await tester.pumpAndSettle();
}

Finder _disclaimerBanner() => find.byWidgetPredicate(
  (w) => w is AppInfoBanner && w.title == _disclaimerTitle,
);

void main() {
  late _RecordingUrlLauncher launcher;

  setUp(() {
    launcher = _RecordingUrlLauncher();
    final previous = UrlLauncherPlatform.instance;
    UrlLauncherPlatform.instance = launcher;
    addTearDown(() => UrlLauncherPlatform.instance = previous);
  });

  group('הודעת אחריות בהתקנת תוסף (#7673)', () {
    testWidgets('התקנה ראשונה מציגה את ההודעה במלואה, מילה במילה', (
      tester,
    ) async {
      await _open(tester, _manifest());

      expect(_disclaimerBanner(), findsOneWidget);
      final banner = tester.widget<AppInfoBanner>(_disclaimerBanner());
      expect(banner.message, _disclaimerParagraphs.join('\n\n'));
      expect(banner.tone, AppInfoBannerTone.warning);
    });

    testWidgets('ההודעה מוצגת גם בהתקנת תוסף פיתוח (עם onConfirm)', (
      tester,
    ) async {
      await _open(tester, _manifest(permissions: const ['notes.read']));
      expect(_disclaimerBanner(), findsOneWidget);
    });

    testWidgets('עדכון של תוסף מותקן אינו חוזר על ההודעה', (tester) async {
      await _open(
        tester,
        _manifest(permissions: const ['notes.read']),
        previousVersion: '1.0.0',
      );
      // הדיאלוג נפתח (יש הרשאה חדשה להחליט עליה), אבל בלי ההודעה.
      expect(find.text('עדכון תוסף: תוסף בדיקה'), findsOneWidget);
      expect(_disclaimerBanner(), findsNothing);
      // גם שורת הפנייה למפתח שמורה להתקנה: חלון העדכון נשאר קומפקטי.
      expect(find.text('דיווח על תקלות ופנייה למפתח'), findsNothing);
      expect(find.text('מפתח: ישראל ישראלי'), findsOneWidget);
    });
  });

  group('פרטי המפתח וקישור לדיווח על תקלות (#7673)', () {
    testWidgets('מציג את דף התוסף שהמפתח הצהיר עליו ופותח אותו בדפדפן', (
      tester,
    ) async {
      await _open(tester, _manifest());

      expect(find.text('מפתח: ישראל ישראלי'), findsOneWidget);
      final link = find.text('דיווח על תקלות ופנייה למפתח');
      expect(link, findsOneWidget);
      expect(find.text('https://example.com/my-plugin'), findsOneWidget);

      await tester.ensureVisible(link);
      await tester.tap(link);
      await tester.pumpAndSettle();

      expect(launcher.launched, ['https://example.com/my-plugin']);
      expect(launcher.modes, [PreferredLaunchMode.externalApplication]);
    });

    testWidgets('בלי דף תוסף — אומר זאת ואינו ממציא כתובת', (tester) async {
      await _open(tester, _manifest(homepage: ''));

      expect(find.text('דיווח על תקלות ופנייה למפתח'), findsOneWidget);
      expect(find.text('המפתח לא ציין כתובת לפנייה'), findsOneWidget);

      await tester.ensureVisible(find.text('המפתח לא ציין כתובת לפנייה'));
      await tester.tap(find.text('המפתח לא ציין כתובת לפנייה'));
      await tester.pumpAndSettle();
      expect(launcher.launched, isEmpty);
    });

    testWidgets('כתובת שאינה http/https אינה נפתחת', (tester) async {
      await _open(tester, _manifest(homepage: 'file:///C:/Windows/system32'));

      expect(find.text('המפתח לא ציין כתובת לפנייה'), findsOneWidget);
      expect(find.text('file:///C:/Windows/system32'), findsNothing);
      await tester.ensureVisible(find.text('המפתח לא ציין כתובת לפנייה'));
      await tester.tap(find.text('המפתח לא ציין כתובת לפנייה'));
      await tester.pumpAndSettle();
      expect(launcher.launched, isEmpty);
    });

    testWidgets('מפתח שלא ציין את שמו — מוצג במפורש', (tester) async {
      await _open(tester, _manifest(author: '  '));
      expect(find.text('מפתח: לא צוין'), findsOneWidget);
    });
  });
}
