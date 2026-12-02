import 'package:flutter/material.dart';
import 'package:mvvm_arc/core/services/storage_service.dart';

class ThemeViewModel extends ChangeNotifier {
  final StorageService service;

  ThemeViewModel(this.service);

  bool isDark = false;

  Future<void> loadTheme() async {
    isDark = await service.getTheme();
    notifyListeners();
  }

  Future<void> toggleTheme(bool value) async {
    isDark = value;
    notifyListeners();

    await service.saveTheme(isDark);
  }
}
