part of 'note_overview_bloc.dart';

enum NoteOverviewStatus { initial, loading, success, failure }

final class NoteOverviewState extends Equatable {
  final NoteOverviewStatus status;

  final List<Note> notes;
  final List<Folder> folders;
  final List<Note> filteredNotes;
  final int? selectedFolderId;
  final String? errorMessage;

  const NoteOverviewState({
    this.status = NoteOverviewStatus.initial,
    this.notes = const [],
    this.filteredNotes = const [],
    this.folders = const [],
    this.selectedFolderId,
    this.errorMessage,
  });

  NoteOverviewState copyWith({
    NoteOverviewStatus? status,
    List<Note>? notes,
    List<Folder>? folders,
    List<Note>? filteredNotes,
    int? selectedFolderId,
    String? errorMessage,
  }) {
    return NoteOverviewState(
      status: status ?? this.status,
      notes: notes ?? this.notes,
      filteredNotes: filteredNotes ?? this.filteredNotes,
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
    filteredNotes,
    selectedFolderId,
    errorMessage,
  ];
}
