import 'package:json_annotation/json_annotation.dart';

part 'note_request_model.g.dart';

@JsonSerializable()
class NoteRequestModel {
  final String title;
  final String body;

  NoteRequestModel({required this.title, required this.body});

  factory NoteRequestModel.fromJson(Map<String, dynamic> json) =>
      _$NoteRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoteRequestModelToJson(this);
}
