// home_provider.dart

import 'package:material_ui/material_ui.dart';

class HomeProvider extends ChangeNotifier {
  int cnt = 0;

  void increment(){
    cnt++;
    notifyListeners();     // part of changeNotifier, it will say all necessary widgets that state is changing
  }

  void decrement(){
    cnt--;
    if(cnt<0) cnt = 0;
    notifyListeners();
  }
}