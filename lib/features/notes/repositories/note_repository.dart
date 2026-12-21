import 'package:mvvm_arc/features/notes/model/note_model.dart';
import 'package:mvvm_arc/features/notes/model/note_request_model.dart';
import 'package:mvvm_arc/features/notes/services/note_service.dart';

class NoteRepository {
  final NoteService service;
  NoteRepository(this.service);

  Future<List<NoteModel>> getNotes() {
    return service.getNotes();
  }

  Future<NoteModel> createNote(NoteRequestModel request) {
    return service.createNote(request);
  }

  Future<NoteModel> updateNote(String id, NoteRequestModel request) {
    return service.updateNote(id, request);
  }

  Future<void> deleteNote(String id) {
    return service.deleteNote(id);
  }
}
