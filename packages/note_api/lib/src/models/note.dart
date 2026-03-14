import 'package:equatable/equatable.dart';

/// {@template note}
///  A simple note model.
/// {@endtemplate}
class Note extends Equatable {
  /// {@macro note}
  const Note({
    this.id,
    required this.title,
    required this.content,
    this.folderId,
  }) : assert(id == null || id > 0, 'id must be greater than 0'),
       assert(
         folderId == null || folderId > 0,
         'folderId must be greater than 0',
       );

  final int? id;

  final String title;

  final String content;

  final int? folderId;

  static const empty = Note(title: '', content: '');

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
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

  Note copyWith({
    int? id,
    String? title,
    String? content,
    int? folderId,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      folderId: folderId ?? this.folderId,
    );
  }

  @override
  List<Object?> get props => [id, title, content, folderId];

  @override
  bool? get stringify => true;
}
