import 'package:flutter/foundation.dart';

class AppStateNotifier extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  void toggleTheme() { _isDarkMode = !_isDarkMode; notifyListeners(); }
  void setAuthenticated(bool v) { _isAuthenticated = v; notifyListeners(); }
}
