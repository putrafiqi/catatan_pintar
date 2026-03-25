part of 'save_note_bloc.dart';

sealed class SaveNoteEvent extends Equatable {
  const SaveNoteEvent();

  @override
  List<Object?> get props => [];
}

final class SaveNoteInitialized extends SaveNoteEvent {
  const SaveNoteInitialized._(this.initialNoteId, this.folderId);

  factory SaveNoteInitialized({int? initialNoteId, int? folderId}) {
    if (initialNoteId != null) {
      return SaveNoteInitialized._(initialNoteId, null);
    } else {
      return SaveNoteInitialized._(null, folderId);
    }
  }

  final int? initialNoteId;
  final int? folderId;

  @override
  List<Object?> get props => [initialNoteId, folderId];
}

final class SaveNoteTitleChanged extends SaveNoteEvent {
  const SaveNoteTitleChanged(this.title);

  final String title;

  @override
  List<Object> get props => [title];
}

final class SaveNoteContentChanged extends SaveNoteEvent {
  const SaveNoteContentChanged(this.content);

  final Document content;

  @override
  List<Object> get props => [content];
}

final class SaveNoteSaved extends SaveNoteEvent {
  const SaveNoteSaved();
}
