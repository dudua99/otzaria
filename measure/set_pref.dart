// LOCAL ONLY (perf29-idle measurement): sets one bool in app_preferences.
import 'package:hive_ce/hive.dart';

Future<void> main(List<String> a) async {
  Hive.init(a[0]);
  final box = await Hive.openBox<dynamic>('app_preferences');
  print('before ${box.get(a[1])}');
  await box.put(a[1], a[2] == 'true');
  print('after ${box.get(a[1])}');
  await box.close();
}
