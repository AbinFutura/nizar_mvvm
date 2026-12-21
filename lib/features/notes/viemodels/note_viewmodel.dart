import 'package:flutter/material.dart';
import 'package:mvvm_arc/features/notes/model/note_model.dart';
import 'package:mvvm_arc/features/notes/model/note_request_model.dart';
import 'package:mvvm_arc/features/notes/repositories/note_repository.dart';

class NoteViewmodel extends ChangeNotifier {
  final NoteRepository repository;
  NoteViewmodel(this.repository) {
    fetchNotes();
  }

  List<NoteModel> notes = [];
  bool isLoading = false;
  String? error;

  bool isFormOpen = false;
  NoteModel? selectedNote;

 final bool _disposed = false;

  Future<void> fetchNotes() async {
    if (isLoading || _disposed) return;

    isLoading = true;
    error = null;
    notifyListeners();

    try {
      notes = await repository.getNotes();
    } catch (e) {
      error = "Unable to fetch notes";
    } finally {
      isLoading = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }

  Future<bool> createNote(NoteRequestModel request) async {
    if (isLoading || _disposed) return false;

    isLoading = true;
    error = null;
    notifyListeners();
    try {
      final newNote = await repository.createNote(request);

      notes.insert(0, newNote);
      return true;
    } catch (e) {
      error = "Unable to create note";
      return false;
    } finally {
      isLoading = false;
      if (!_disposed) {
        notifyListeners();
      }
    }
  }
}
