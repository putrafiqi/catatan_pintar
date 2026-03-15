import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'save_note_event.dart';
part 'save_note_state.dart';

class SaveNoteBloc extends Bloc<SaveNoteEvent, SaveNoteState> {
  SaveNoteBloc(this._noteRepository, {Note? initialNote, int? folderId})
    : assert(
        folderId == null || initialNote == null,
        'folderId provided, initialNote must be null',
      ),
      super(
        SaveNoteState(
          note: initialNote,
          title: initialNote?.title ?? '',
          content: initialNote?.content ?? '',
          folderId: initialNote?.folderId ?? folderId,
          status: SaveNoteStatus.initial,
        ),
      ) {
    on<SaveNoteTitleChanged>(_onSaveNoteTitleChanged);
    on<SaveNoteContentChanged>(_onSaveNoteContentChanged);
    on<SaveNoteSaved>(_onSaveNoteSaved);
  }

  final INoteRepository _noteRepository;

  void _onSaveNoteTitleChanged(
    SaveNoteTitleChanged event,
    Emitter<SaveNoteState> emit,
  ) {
    log(state.toString());
    emit(
      state.copyWith(
        title: event.title,
      ),
    );
  }

  void _onSaveNoteContentChanged(
    SaveNoteContentChanged event,
    Emitter<SaveNoteState> emit,
  ) {
    emit(
      state.copyWith(
        content: event.content,
      ),
    );
  }

  void _onSaveNoteSaved(
    SaveNoteSaved event,
    Emitter<SaveNoteState> emit,
  ) async {
    if (state.isNewNote) {
      if (state.title.isEmpty && state.content.isEmpty) {
        return;
      }
      emit(
        state.copyWith(
          status: SaveNoteStatus.loading,
        ),
      );
      log(state.toString());
      final result = await _noteRepository.addNote(
        state.title,
        state.content,
        folderId: state.folderId,
      );

      return switch (result) {
        Success(value: final newNote) => emit(
          state.copyWith(
            note: newNote,
            title: newNote.title,
            content: newNote.content,
            folderId: newNote.folderId,
            status: SaveNoteStatus.success,
          ),
        ),
        Failure() => emit(
          state.copyWith(
            errorMessage: 'Failed to save note, please try again.',
            status: SaveNoteStatus.failure,
          ),
        ),
      };
    } else {
      emit(
        state.copyWith(
          status: SaveNoteStatus.loading,
        ),
      );
      if (state.title.isEmpty && state.content.isEmpty) {
        final result = await _noteRepository.deleteNote(state.note!.id!);
        return switch (result) {
          Success() => emit(
            state.copyWith(
              note: null,
              title: '',
              content: '',
              folderId: null,
              status: SaveNoteStatus.success,
            ),
          ),
          Failure() => emit(
            state.copyWith(
              errorMessage: 'Failed to delete note, please try again.',
              status: SaveNoteStatus.failure,
            ),
          ),
        };
      }
      final result = await _noteRepository.updateNote(
        state.note!.id!,
        title: state.title,
        content: state.content,
        folderId: state.note?.folderId,
      );

      return switch (result) {
        Success(value: final updatedNote) => emit(
          state.copyWith(
            note: updatedNote,
            title: updatedNote.title,
            content: updatedNote.content,
            folderId: updatedNote.folderId,
            status: SaveNoteStatus.success,
          ),
        ),
        Failure() => emit(
          state.copyWith(
            errorMessage: 'Failed to update note, please try again.',
            status: SaveNoteStatus.failure,
          ),
        ),
      };
    }
  }
}
