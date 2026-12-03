import 'package:material_ui/material_ui.dart';
import 'package:to_do_list_app/model/app_model.dart';

class TodoProvider extends ChangeNotifier{
  final List<ToDoModel> todolist = [];

  void addToList(String todo, String priority){
    todolist.add(ToDoModel(title: todo, priority: priority));
    notifyListeners();
  }

  void removelist(int idx){
    todolist.removeAt(idx);
    notifyListeners();
  }

  void toggleCompleted(int idx){
    todolist[idx].isDone = !todolist[idx].isDone;
    notifyListeners();
  }

}
