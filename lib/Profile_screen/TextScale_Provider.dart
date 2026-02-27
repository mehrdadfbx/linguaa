import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TextScaleProvider extends ChangeNotifier {
  static const String _prefsKey = 'textScaleFactor';
  final double _defaultScale = 1.0;

  double _scale;

  TextScaleProvider({required double initialScale}) : _scale = initialScale;

  double get scale => _scale;

  Future<void> setScale(double newScale) async {
    if (_scale == newScale) return;
    _scale = newScale;
    notifyListeners();
    await _saveToPrefs();
  }

  Future<void> _saveToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_prefsKey, _scale);
  }

  static Future<double> loadInitialScale() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_prefsKey) ?? 1.0;
  }
}
