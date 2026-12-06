import 'package:hive_ce_flutter/hive_ce_flutter.dart';
import 'package:powasys_frontend/config/theme_config.dart';

late Box _box;
late ThemeSettings _themeSettings;

Future<void> initConfig() async {
  await Hive.initFlutter();
  _box = await Hive.openBox('settings');
  _themeSettings = ThemeSettings(_box);
}

ThemeSettings get themeSettings => _themeSettings;
