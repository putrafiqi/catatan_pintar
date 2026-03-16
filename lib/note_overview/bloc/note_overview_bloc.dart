import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:local_note_data_source/local_note_data_source.dart'
    hide Note, Folder;
import 'package:note_repository/note_repository.dart';

part 'note_overview_event.dart';
part 'note_overview_state.dart';

class NoteOverviewBloc extends Bloc<NoteOverviewEvent, NoteOverviewState> {
  NoteOverviewBloc(this._noteRepository) : super(const NoteOverviewState()) {
    on<NoteOverviewSubscriptionRequested>(_onNoteOverviewSubscriptionRequested);
    on<NoteOverviewFolderSelected>(_onNoteOverviewFolderSelected);
    on<NoteOverviewNoteDeleted>(_onNoteOverviewNoteDeleted);
  }

  final NoteRepository _noteRepository;

  void _onNoteOverviewNoteDeleted(
    NoteOverviewNoteDeleted event,
    Emitter<NoteOverviewState> emit,
  ) async {
    final result = await _noteRepository.deleteNote(event.noteId);

    return switch (result) {
      Success() => emit(
        state.copyWith(
          status: NoteOverviewStatus.success,
        ),
      ),
      Failure() => emit(
        state.copyWith(
          errorMessage: 'Failed to delete note, please try again.',
          status: NoteOverviewStatus.failure,
        ),
      ),
    };
  }

  void _onNoteOverviewFolderSelected(
    NoteOverviewFolderSelected event,
    Emitter<NoteOverviewState> emit,
  ) {
    if (event.folderId <= 0) {
      emit(state.copyWith(selectedFolderId: 0));
      return;
    }
    emit(state.copyWith(selectedFolderId: event.folderId));
  }

  void _onNoteOverviewSubscriptionRequested(
    NoteOverviewSubscriptionRequested event,
    Emitter<NoteOverviewState> emit,
  ) async {
    emit(
      state.copyWith(
        status: NoteOverviewStatus.loading,
      ),
    );

    await Future.wait(
      [
        emit.forEach<List<Note>>(
          _noteRepository.getNotes(),
          onData: (notes) => state.copyWith(
            notes: notes,
            status: NoteOverviewStatus.success,
          ),
          onError: (e, _) {
            if (e is LocalNoteDataSourceException) {
              return state.copyWith(
                errorMessage: e.message,
                status: NoteOverviewStatus.failure,
              );
            }
            return state.copyWith(
              errorMessage: 'An unknown error occurred, please try again.',
              status: NoteOverviewStatus.failure,
            );
          },
        ),

        emit.forEach<List<Folder>>(
          _noteRepository.getFolders(),
          onData: (folders) => state.copyWith(
            folders: folders,
            status: NoteOverviewStatus.success,
            selectedFolderId: folders.any((f) => f.id == state.selectedFolderId)
                ? state.selectedFolderId
                : 0,
          ),
          onError: (e, _) {
            if (e is LocalNoteDataSourceException) {
              return state.copyWith(
                errorMessage: e.message,
                status: NoteOverviewStatus.failure,
              );
            }

            return state.copyWith(
              errorMessage: 'An unknown error occurred, please try again.',
              status: NoteOverviewStatus.failure,
            );
          },
        ),
      ],
    );
  }
}
