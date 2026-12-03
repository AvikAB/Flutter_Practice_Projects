import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list_app/provider/todo_provider.dart';
import 'package:to_do_list_app/screens/add_todo_screen.dart';
import 'package:to_do_list_app/screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => TodoProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'To Do List',
        routes: {
          '/': (context) => HomeScreen(),
          '/add_todo':(context) => AddTodoScreen(),
        }
      )
    );
  }
}
