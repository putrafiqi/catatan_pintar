import 'package:equatable/equatable.dart';

/// {@template note}
///  A simple note model.
/// {@endtemplate}
class Note extends Equatable {
  /// {@macro note}
  const Note({
    required this.id,
    required this.title,
    required this.content,
    this.folderId,
  });

  final int id;

  final String title;

  final String content;

  final int? folderId;

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int,
      title: map['title'] as String,
      content: map['content'] as String,
      folderId: map['folder_id'] as int?,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'folder_id': folderId,
    };
  }

  @override
  List<Object?> get props => [id, title, content, folderId];

  @override
  bool? get stringify => true;
}
