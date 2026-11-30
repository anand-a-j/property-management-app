// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Document _$DocumentFromJson(Map<String, dynamic> json) => _Document(
  name: json['name'] as String,
  path: json['path'] as String,
  size: (json['size'] as num).toInt(),
  contentType: json['contentType'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$DocumentToJson(_Document instance) => <String, dynamic>{
  'name': instance.name,
  'path': instance.path,
  'size': instance.size,
  'contentType': instance.contentType,
  'createdAt': instance.createdAt.toIso8601String(),
};
