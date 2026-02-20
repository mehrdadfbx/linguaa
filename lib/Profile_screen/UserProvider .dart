import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String _name =
      'danyal'; // initial value – could be loaded from SharedPreferences etc.

  String get name => _name;

  void updateName(String newName) {
    if (_name != newName) {
      _name = newName;
      notifyListeners();
    }
  }
}
