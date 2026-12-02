// add_note_screen.dart

import 'package:material_ui/material_ui.dart';
import 'package:notes_app/models/note_model.dart';
import 'package:notes_app/provider/note_provider.dart';
import 'package:provider/provider.dart';

class AddNoteScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<AddNoteScreen> createState() => _AddNoteScreenState();
}

class _AddNoteScreenState extends State<AddNoteScreen> {
  TextEditingController title = TextEditingController();
  TextEditingController desc = TextEditingController();
  GlobalKey<FormState> gkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Note'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Form(
          key: gkey,
          child: Column(
            spacing: 20,
            children: [
              TextFormField(
                controller: title,
                decoration: InputDecoration(
                  hintText: 'Title',
                ),
              ),
        
              TextFormField(
                controller: desc,
                decoration: InputDecoration(
                  hintText: 'Description',
                ),
                maxLines: 3,
              ),

              ElevatedButton(
                onPressed: (){
                  if(gkey.currentState!.validate()){
                    NoteModel note = NoteModel(title.text, desc.text);
                    Provider.of<NoteProvider>(context, listen: false).addNote(note);
                    Navigator.pop(context);  // it will save & delete the curr page
                  }
                }, 
                child: Text('Save'),
              )
            ]
          ),
        ),
      )
    );
  }
}