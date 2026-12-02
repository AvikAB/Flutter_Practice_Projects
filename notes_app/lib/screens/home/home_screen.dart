// home_screen.dart

import 'package:material_ui/material_ui.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Notes'),
        centerTitle: true,
      ),

      body: Consumer<NoteProvider>(
        builder: (context, provider, child) {
          return provider.notes.isEmpty ? Center(child: Text('Empty Notes')) :
          ListView(
            children: [
              for(NoteModel note in provider.notes)  // using notes from NoteProvider
                ListTile(
                  title: Text(note.title),
                  subtitle: Text(note.desc),
                  leading: Icon(Icons.notes),
                  trailing: IconButton(
                    icon: Icon(Icons.delete), 
                    onPressed: () {
                      provider.deleteNote(note);
                    },
                  ),
                )
            ],
          );
        }
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          Navigator.pushNamed(context, '/addNote');
        },
        child: Icon(Icons.add),
      ),
    );
  }
}