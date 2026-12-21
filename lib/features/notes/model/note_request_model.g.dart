// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoteRequestModel _$NoteRequestModelFromJson(Map<String, dynamic> json) =>
    NoteRequestModel(
      title: json['title'] as String,
      body: json['body'] as String,
    );

Map<String, dynamic> _$NoteRequestModelToJson(NoteRequestModel instance) =>
    <String, dynamic>{'title': instance.title, 'body': instance.body};
