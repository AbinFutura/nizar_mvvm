
import 'package:mvvm_arc/core/constants/api_endpoints.dart';
import 'package:mvvm_arc/core/network/dio_client.dart';
import 'package:mvvm_arc/features/notes/model/note_model.dart';
import 'package:mvvm_arc/features/notes/model/note_request_model.dart';

class NoteService {
  final DioClient dioClient;

  NoteService(this.dioClient);

  //read
  Future<List<NoteModel>> getNotes() async {
    final response = await dioClient.get(ApiEndpoints.notes);

    final List<dynamic> data = response.data;

    return data.map((json) => NoteModel.fromJson(json)).toList();
  }

  //create
  Future<NoteModel> createNote(NoteRequestModel request) async {
    final response = await dioClient.post(
      ApiEndpoints.notes,
      data: request.toJson(),
    );
    return NoteModel.fromJson(response.data);
  }

  //update
  Future<NoteModel> updateNote(String id, NoteRequestModel request) async {
    final response = await dioClient.patch(
      ApiEndpoints.noteById(id),
      data: request.toJson(),
    );
    return NoteModel.fromJson(response.data);
  }

  //delete
  Future<void> deleteNote(String id) async {
    await dioClient.delete(ApiEndpoints.noteById(id));
  }
}
