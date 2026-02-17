import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AvatarProvider extends ChangeNotifier {
  static const String _prefKey = 'mainAvatarIndex';
  int _mainAvatarIndex = 0; // مقدار پیش‌فرض

  int get mainAvatarIndex => _mainAvatarIndex;

  AvatarProvider() {
    _loadFromPrefs(); // بارگذاری مقدار ذخیره‌شده هنگام ایجاد Provider
  }

  // تغییر آواتار اصلی و ذخیره‌سازی
  void changeAvatar(int newIndex) {
    if (_mainAvatarIndex != newIndex) {
      _mainAvatarIndex = newIndex;
      _saveToPrefs(newIndex);
      notifyListeners(); // اطلاع‌رسانی به ویجت‌ها برای بازسازی
    }
  }

  // بارگذاری از SharedPreferences
  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _mainAvatarIndex = prefs.getInt(_prefKey) ?? 0;
    notifyListeners();
  }

  // ذخیره در SharedPreferences
  Future<void> _saveToPrefs(int index) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefKey, index);
  }
}
