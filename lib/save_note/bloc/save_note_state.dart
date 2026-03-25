part of 'save_note_bloc.dart';

enum SaveNoteStatus {
  initial,
  initialSuccess,
  initialFailure,
  loading,
  success,
  failure,
}

final class SaveNoteState extends Equatable {
  final Note? note;
  final String title;
  final Document content;
  final int? folderId;
  final String? errorMessage;
  final SaveNoteStatus status;

  bool get isNewNote => note == null;

  const SaveNoteState({
    this.note,
    required this.title,
    required this.content,
    this.folderId,
    this.errorMessage,
    this.status = SaveNoteStatus.initial,
  });

  SaveNoteState copyWith({
    Note? note,
    String? title,
    Document? content,
    int? folderId,
    String? errorMessage,
    SaveNoteStatus? status,
  }) {
    return SaveNoteState(
      note: note ?? this.note,
      title: title ?? this.title,
      content: content ?? this.content,
      folderId: folderId ?? this.folderId,
      errorMessage: errorMessage ?? this.errorMessage,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    note,
    title,
    content,
    errorMessage,
    folderId,
    status,
  ];

  @override
  bool? get stringify => true;
}
