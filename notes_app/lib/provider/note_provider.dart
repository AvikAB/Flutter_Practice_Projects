// note_provider.dart

import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:notes_app/models/note_model.dart';

class NoteProvider with ChangeNotifier{
  List<NoteModel> notes = [];   // all added notes will be present here
  // NoteModel is the type here

  void addNote(NoteModel note){
    notes.add(note);
    notifyListeners();
  }

  void deleteNote(NoteModel note){
    notes.remove(note);
    notifyListeners();
  }
}