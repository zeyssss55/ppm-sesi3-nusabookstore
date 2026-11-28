import 'package:material_ui/material_ui.dart';

/// State Manager untuk pengaturan tema aplikasi (Light Mode & Dark Mode).
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Beralih antara Light Mode dan Dark Mode lalu memberi tahu seluruh listener.
  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}
