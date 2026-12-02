// main.dart

import 'package:material_ui/material_ui.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:notes_app/screens/add_note/add_note_screen.dart';
import 'package:notes_app/screens/home/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider (
        create: (context) => NoteProvider(),  // set up NoteProvider for all
        child: MaterialApp(
        debugShowCheckedModeBanner: false,
        routes: {
          '/':(context) => HomeScreen(),
          '/addNote': (context) => AddNoteScreen(),
        },
      ),
    );
  }
}