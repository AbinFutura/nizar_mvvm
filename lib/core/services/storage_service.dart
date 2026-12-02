import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  //instance of shared preferences
  final prefs = SharedPreferencesAsync();

  Future<void> saveTheme(bool isDark) async {
    await prefs.setBool('isDark', isDark);
  }

  Future<bool> getTheme() async {
    return await prefs.getBool('isDark') ?? false;
  }
}
