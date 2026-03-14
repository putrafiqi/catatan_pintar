import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'note_overview_event.dart';
part 'note_overview_state.dart';

class NoteOverviewBloc extends Bloc<NoteOverviewEvent, NoteOverviewState> {
  final NoteRepository _noteRepository;
  NoteOverviewBloc(this._noteRepository) : super(const NoteOverviewState()) {
    on<NoteOverviewSubscriptionRequested>(_onNoteOverviewSubscriptionRequested);
    on<NoteOverviewFolderSelected>(_onNoteOverviewFolderSelected);
    on<NoteOverviewNoteDeleted>(_onNoteOverviewNoteDeleted);
  }

  void _onNoteOverviewNoteDeleted(
    NoteOverviewNoteDeleted event,
    Emitter<NoteOverviewState> emit,
  ) async {
    await _noteRepository.deleteNote(event.noteId);
  }

  void _onNoteOverviewFolderSelected(
    NoteOverviewFolderSelected event,
    Emitter<NoteOverviewState> emit,
  ) {
    if (event.folderId == null) {
      emit(
        state.copyWith(
          selectedFolderId: null,
          filteredNotes: state.notes,
        ),
      );
      debugPrint('${state.selectedFolderId}selected folder id');
      return;
    }

    final filteredNotes = state.notes
        .where((note) => note.folderId == event.folderId)
        .toList();

    emit(
      state.copyWith(
        selectedFolderId: event.folderId,
        filteredNotes: filteredNotes,
      ),
    );
  }

  void _onNoteOverviewSubscriptionRequested(
    NoteOverviewSubscriptionRequested event,
    Emitter<NoteOverviewState> emit,
  ) async {
    await Future.wait([
      emit.forEach<List<Note>>(
        _noteRepository.getNotes(),
        onData: (notes) {
          final filteredNotes = state.selectedFolderId != null
              ? notes
                    .where((note) => note.folderId == state.selectedFolderId)
                    .toList()
              : notes;

          return state.copyWith(
            notes: notes,
            filteredNotes: filteredNotes,
            status: NoteOverviewStatus.success,
          );
        },
        onError: (_, _) => state.copyWith(status: NoteOverviewStatus.failure),
      ),
      emit.forEach<List<Folder>>(
        _noteRepository.getFolders(),
        onData: (folders) => state.copyWith(folders: folders),
        onError: (_, _) => state.copyWith(status: NoteOverviewStatus.failure),
      ),
    ]);
  }
}
