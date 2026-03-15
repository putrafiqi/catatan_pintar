import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'note_overview_event.dart';
part 'note_overview_state.dart';

class NoteOverviewBloc extends Bloc<NoteOverviewEvent, NoteOverviewState> {
  NoteOverviewBloc(this._noteRepository) : super(const NoteOverviewState()) {
    on<NoteOverviewSubscriptionRequested>(_onNoteOverviewSubscriptionRequested);
    on<NoteOverviewFolderSelected>(_onNoteOverviewFolderSelected);
    on<NoteOverviewNoteDeleted>(_onNoteOverviewNoteDeleted);
  }

  final INoteRepository _noteRepository;

  void _onNoteOverviewNoteDeleted(
    NoteOverviewNoteDeleted event,
    Emitter<NoteOverviewState> emit,
  ) async {
    final result = await _noteRepository.deleteNote(event.noteId);
    final currentSelectedFolderId = state.selectedFolderId;

    return switch (result) {
      Success() => emit(
        state.copyWith(
          status: NoteOverviewStatus.success,
          selectedFolderId: currentSelectedFolderId,
        ),
      ),
      Failure() => emit(
        state.copyWith(
          errorMessage: 'Failed to delete note, please try again.',
          selectedFolderId: currentSelectedFolderId,
          status: NoteOverviewStatus.failure,
        ),
      ),
    };
  }

  void _onNoteOverviewFolderSelected(
    NoteOverviewFolderSelected event,
    Emitter<NoteOverviewState> emit,
  ) {
    emit(state.copyWith(selectedFolderId: event.folderId));
  }

  void _onNoteOverviewSubscriptionRequested(
    NoteOverviewSubscriptionRequested event,
    Emitter<NoteOverviewState> emit,
  ) async {
    final currentSelectedFolderId = state.selectedFolderId;

    emit(
      state.copyWith(
        status: NoteOverviewStatus.loading,
        selectedFolderId: currentSelectedFolderId,
      ),
    );

    await Future.wait(
      [
        emit.forEach<List<Note>>(
          _noteRepository.getNotes(),
          onData: (notes) => state.copyWith(
            notes: notes,
            status: NoteOverviewStatus.success,
            selectedFolderId: currentSelectedFolderId,
          ),
          onError: (e, _) {
            if (e is NoteApiException) {
              return state.copyWith(
                errorMessage: e.message,
                status: NoteOverviewStatus.failure,
                selectedFolderId: currentSelectedFolderId,
              );
            }
            return state.copyWith(
              errorMessage: 'An unknown error occurred, please try again.',
              status: NoteOverviewStatus.failure,
              selectedFolderId: currentSelectedFolderId,
            );
          },
        ),

        emit.forEach<List<Folder>>(
          _noteRepository.getFolders(),
          onData: (folders) => state.copyWith(
            folders: folders,
            status: NoteOverviewStatus.success,
            selectedFolderId:
                folders.any((f) => f.id == currentSelectedFolderId)
                ? currentSelectedFolderId
                : null,
          ),
          onError: (e, _) {
            if (e is NoteApiException) {
              return state.copyWith(
                errorMessage: e.message,
                status: NoteOverviewStatus.failure,
                selectedFolderId: currentSelectedFolderId,
              );
            }

            return state.copyWith(
              errorMessage: 'An unknown error occurred, please try again.',
              status: NoteOverviewStatus.failure,
              selectedFolderId: currentSelectedFolderId,
            );
          },
        ),
      ],
    );
  }
}
