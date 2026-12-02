// note_model.dart

/* Model is a class here, Its a blueprint for how note's data will be organized. Each & every notes has a model,
It will takes all data in a structure way. For every note, don't create a single class. 
Just call this class & take all notes data in a structured way.

NoteModel is the type, when we use it in another sector.
*/

class NoteModel {
  String title, desc;
  NoteModel(this.title, this.desc);   // constructor
}