part of 'note_overview_bloc.dart';

sealed class NoteOverviewEvent extends Equatable {
  const NoteOverviewEvent();

  @override
  List<Object?> get props => [];
}

final class NoteOverviewSubscriptionRequested extends NoteOverviewEvent {
  const NoteOverviewSubscriptionRequested();
}

final class NoteOverviewFolderSelected extends NoteOverviewEvent {
  final int? folderId;
  const NoteOverviewFolderSelected(this.folderId);

  @override
  List<Object?> get props => [folderId];
}

final class NoteOverviewNoteDeleted extends NoteOverviewEvent {
  final int noteId;
  const NoteOverviewNoteDeleted(this.noteId);

  @override
  List<Object?> get props => [noteId];
}
