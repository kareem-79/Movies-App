import 'package:shared_preferences/shared_preferences.dart';

import '../resources/constant_manager.dart';

class PrefsManager {
  static late SharedPreferences prefs;

  static Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveEntering() async {
    await prefs.setBool(ConstantManager.isFirst, true);
  }

  static bool checkEntering() {
    return prefs.getBool(ConstantManager.isFirst) ?? false;
  }
}
