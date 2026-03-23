part of 'save_note_bloc.dart';

sealed class SaveNoteEvent extends Equatable {
  const SaveNoteEvent();

  @override
  List<Object> get props => [];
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
