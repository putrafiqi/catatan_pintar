import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'save_note_event.dart';
part 'save_note_state.dart';

class SaveNoteBloc extends Bloc<SaveNoteEvent, SaveNoteState> {
  final NoteRepository _noteRepository;
  final int? _folderId;
  SaveNoteBloc(this._noteRepository, {Note? initialNote, int? folderId})
    : assert(
        initialNote == null || folderId == null,
        'initial note is not empty, folder id must be null',
      ),
      _folderId = folderId,
      super(SaveNoteState(note: initialNote ?? Note.empty)) {
    on<SaveNoteTitleChanged>(_onSaveNoteTitleChanged);
    on<SaveNoteContentChanged>(_onSaveNoteContentChanged);
    on<SaveNoteSaved>(_onSaveNoteSaved);
  }

  void _onSaveNoteTitleChanged(
    SaveNoteTitleChanged event,
    Emitter<SaveNoteState> emit,
  ) {
    emit(
      state.copyWith(
        note: state.note.copyWith(title: event.title),
      ),
    );
  }

  void _onSaveNoteContentChanged(
    SaveNoteContentChanged event,
    Emitter<SaveNoteState> emit,
  ) {
    emit(
      state.copyWith(
        note: state.note.copyWith(content: event.content),
      ),
    );
  }

  void _onSaveNoteSaved(
    SaveNoteSaved event,
    Emitter<SaveNoteState> emit,
  ) async {
    // if note is empty, do nothing
    if (state.note == Note.empty) return;

    // if folder id is not null and note's folder id is null, set note's folder id to folder id
    if (_folderId != null && state.note.folderId == null) {
      emit(state.copyWith(note: state.note.copyWith(folderId: _folderId)));
      debugPrint(
        'saving note with folder id: ${state.note.folderId.toString()}',
      );
      await _noteRepository.saveNote(state.note);

      return;
    }
    debugPrint(
      'saving note with folder id: ${state.note.folderId.toString()}',
    );
    await _noteRepository.saveNote(state.note);
  }
}
