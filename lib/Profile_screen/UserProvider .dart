import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String _name = 'danyal';

  String get name => _name;

  void updateName(String newName) {
    if (_name != newName) {
      _name = newName;
      notifyListeners();
    }
  }
}
