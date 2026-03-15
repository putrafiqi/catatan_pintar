import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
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
    try {
      await _noteRepository.deleteNote(event.noteId);
    } on NoteApiException catch (e) {
      emit(
        state.copyWith(
          errorMessage: e.message,
          status: NoteOverviewStatus.failure,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          errorMessage: 'An unknown error occurred, please try again.',
          status: NoteOverviewStatus.failure,
        ),
      );
    }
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
    emit(state.copyWith(status: NoteOverviewStatus.loading));

    await Future.wait(
      [
        emit.forEach<List<Note>>(
          _noteRepository.getNotes(),
          onData: (notes) => state.copyWith(
            notes: notes,
            status: NoteOverviewStatus.success,
          ),
          onError: (e, _) {
            if (e is NoteApiException) {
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
          onData: (folders) => state.copyWith(folders: folders),
          onError: (e, _) {
            if (e is NoteApiException) {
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
