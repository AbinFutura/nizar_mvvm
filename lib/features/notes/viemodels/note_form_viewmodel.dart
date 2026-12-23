import 'package:flutter/widgets.dart';
import 'package:mvvm_arc/features/notes/model/note_model.dart';
import 'package:mvvm_arc/features/notes/model/note_request_model.dart';

class NoteFormViewmodel extends ChangeNotifier {
  final NoteModel? note;
  final formKey = GlobalKey<FormState>();

  final TextEditingController titleController;
  final TextEditingController bodyController;

  NoteFormViewmodel(this.note)
    : titleController = TextEditingController(text: note?.title ?? ""),
      bodyController = TextEditingController(text: note?.body ?? '');

  NoteRequestModel createRequest() {
    return NoteRequestModel(
      title: titleController.text.trim(),
      body: bodyController.text.trim(),
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    bodyController.dispose();
    super.dispose();
  }
}
