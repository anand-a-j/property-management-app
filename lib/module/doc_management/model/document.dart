import 'package:freezed_annotation/freezed_annotation.dart';

part 'document.freezed.dart';
part 'document.g.dart';

@freezed
abstract class Document with _$Document {
  @JsonSerializable(explicitToJson: true)
  const factory Document({
    required String name,
    required String path,
    required int size,
    required String contentType,
    required DateTime createdAt,
  }) = _Document;

  factory Document.fromJson(Map<String, dynamic> json) =>
      _$DocumentFromJson(json);
}
