part of 'note_overview_bloc.dart';

enum NoteOverviewStatus { initial, loading, success, failure }

final class NoteOverviewState extends Equatable {
  const NoteOverviewState({
    this.status = NoteOverviewStatus.initial,
    this.notes = const [],
    this.folders = const [],
    this.selectedFolderId,
    this.errorMessage,
  });

  final NoteOverviewStatus status;

  final List<Note> notes;

  final List<Folder> folders;

  final int? selectedFolderId;

  final String? errorMessage;

  List<Note> get filteredNotes {
    if (selectedFolderId == null) {
      return notes;
    }
    return notes.where((note) => note.folderId == selectedFolderId).toList();
  }

  NoteOverviewState copyWith({
    NoteOverviewStatus? status,
    List<Note>? notes,
    List<Folder>? folders,
    int? selectedFolderId,
    String? errorMessage,
  }) {
    return NoteOverviewState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      folders: folders ?? this.folders,
      selectedFolderId: selectedFolderId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    notes,
    folders,
    selectedFolderId,
    errorMessage,
  ];
}
