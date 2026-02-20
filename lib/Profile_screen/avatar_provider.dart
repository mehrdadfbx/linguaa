import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AvatarProvider extends ChangeNotifier {
  static const List<String> avatars = [
    'assets/SVG/Ava1.png',
    'assets/SVG/Ava6.png',
    'assets/SVG/Ava2.png',
    'assets/SVG/Ava3.png',
    'assets/SVG/Ava4.png',
    'assets/SVG/Ava5.png',
  ];

  static const String _prefKey = 'mainAvatarIndex';
  int _mainAvatarIndex = 0;

  int get mainAvatarIndex => _mainAvatarIndex;

  // getter جدید برای دریافت مسیر آواتار فعلی
  String get currentAvatar => avatars[_mainAvatarIndex];

  AvatarProvider() {
    _loadFromPrefs();
  }

  void changeAvatar(int newIndex) {
    if (_mainAvatarIndex != newIndex) {
      _mainAvatarIndex = newIndex;
      _saveToPrefs(newIndex);
      notifyListeners();
    }
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _mainAvatarIndex = prefs.getInt(_prefKey) ?? 0;
    notifyListeners();
  }

  Future<void> _saveToPrefs(int index) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefKey, index);
  }
}
