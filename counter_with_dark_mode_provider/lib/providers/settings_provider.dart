// settings_provider.dart

import 'package:material_ui/material_ui.dart';

class SettingsProvider extends ChangeNotifier{
  ThemeMode mode = ThemeMode.light;   // by default it will be light mode

  void toggleTheme(){
    if(mode==ThemeMode.light){
      mode = ThemeMode.dark;
    } else {
      mode = ThemeMode.light;
    }
    notifyListeners();
  }
}