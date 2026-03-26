import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:note_repository/note_repository.dart';

part 'save_note_event.dart';
part 'save_note_state.dart';

class SaveNoteBloc extends Bloc<SaveNoteEvent, SaveNoteState> {
  SaveNoteBloc(this._noteRepository)
    : super(
        SaveNoteState(
          title: '',
          content: Document(),
        ),
      ) {
    on<SaveNoteInitialized>(_onSaveNoteInitialized);
    on<SaveNoteTitleChanged>(_onSaveNoteTitleChanged);
    on<SaveNoteContentChanged>(_onSaveNoteContentChanged);
    on<SaveNoteSaved>(_onSaveNoteSaved);
  }

  final NoteRepository _noteRepository;

  void _onSaveNoteTitleChanged(
    SaveNoteTitleChanged event,
    Emitter<SaveNoteState> emit,
  ) {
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
    final isEmptyNote =
        state.title.trim().isEmpty &&
        state.content.toPlainText().trim().isEmpty;

    if (state.isNewNote) {
      if (isEmptyNote) return;

      await _createNote(event, emit);
    } else {
      if (isEmptyNote) {
        await _deleteNote(emit);
      } else {
        await _updateNote(emit);
      }
    }
  }

  Future<void> _createNote(
    SaveNoteSaved event,
    Emitter<SaveNoteState> emit,
  ) async {
    emit(state.copyWith(status: SaveNoteStatus.loading));

    final result = await _noteRepository.addNote(
      state.title,
      jsonEncode(state.content.toDelta().toJson()),
      folderId: state.folderId,
    );

    final nextState = switch (result) {
      Success(value: final newNote) => state.copyWith(
        note: newNote,
        title: newNote.title,
        content: Document.fromJson(jsonDecode(newNote.content)),
        folderId: newNote.folderId,
        status: SaveNoteStatus.success,
      ),
      Failure() => state.copyWith(
        errorMessage: 'Failed to save note, please try again.',
        status: SaveNoteStatus.failure,
      ),
    };

    emit(nextState);
  }

  Future<void> _updateNote(Emitter<SaveNoteState> emit) async {
    emit(state.copyWith(status: SaveNoteStatus.loading));

    final result = await _noteRepository.updateNote(
      state.note!.id,
      title: state.title,
      content: jsonEncode(state.content.toDelta().toJson()),
      folderId: state.note?.folderId,
    );

    final nextState = switch (result) {
      Success(value: final updatedNote) => state.copyWith(
        note: updatedNote,
        title: updatedNote.title,
        content: Document.fromJson(jsonDecode(updatedNote.content)),
        folderId: updatedNote.folderId,
        status: SaveNoteStatus.success,
      ),
      Failure() => state.copyWith(
        errorMessage: 'Failed to update note, please try again.',
        status: SaveNoteStatus.failure,
      ),
    };

    emit(nextState);
  }

  Future<void> _deleteNote(Emitter<SaveNoteState> emit) async {
    emit(state.copyWith(status: SaveNoteStatus.loading));

    final result = await _noteRepository.deleteNote(state.note!.id);

    final nextState = switch (result) {
      Success() => state.copyWith(
        note: null,
        title: '',
        content: Document(),
        folderId: null,
        status: SaveNoteStatus.success,
      ),
      Failure() => state.copyWith(
        errorMessage: 'Failed to delete note, please try again.',
        status: SaveNoteStatus.failure,
      ),
    };

    emit(nextState);
  }

  void _onSaveNoteInitialized(
    SaveNoteInitialized event,
    Emitter<SaveNoteState> emit,
  ) async {
    if (event.initialNoteId == null) {
      emit(
        state.copyWith(
          note: null,
          folderId: event.folderId,
          status: SaveNoteStatus.initialSuccess,
        ),
      );
      return;
    }

    final result = await _noteRepository.getNote(event.initialNoteId!);

    return switch (result) {
      Success(value: final note) => emit(
        state.copyWith(
          note: note,
          title: note.title,
          content: Document.fromJson(jsonDecode(note.content)),
          folderId: note.folderId,
          status: SaveNoteStatus.initialSuccess,
        ),
      ),
      Failure() => emit(
        state.copyWith(
          errorMessage: 'Failed to load note, please try again.',
          status: SaveNoteStatus.initialFailure,
        ),
      ),
    };
  }

  @override
  Future<void> close() {
    if (!isClosed) {
      add(SaveNoteSaved());
    }
    return super.close();
  }
}
