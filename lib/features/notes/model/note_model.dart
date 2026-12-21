import 'package:json_annotation/json_annotation.dart';

part 'note_model.g.dart';

@JsonSerializable()
class NoteModel {
  final String id;
  final String title;
  final String body;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  NoteModel({
    required this.id,
    required this.title,
    required this.body,
    required this.createdAt,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoteModelToJson(this);
}
