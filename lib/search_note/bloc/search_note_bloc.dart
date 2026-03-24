import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:note_repository/note_repository.dart';

part 'search_note_event.dart';
part 'search_note_state.dart';

class SearchNoteBloc extends Bloc<SearchNoteEvent, SearchNoteState> {
  final NoteRepository _noteRepository;
  SearchNoteBloc(this._noteRepository) : super(SearchNoteInitial()) {
    on<SearchNoteQueryChanged>(_searchNoteQueryChanged);
  }

  Future<void> _searchNoteQueryChanged(
    SearchNoteQueryChanged event,
    Emitter<SearchNoteState> emit,
  ) async {
    emit(SearchNoteLoading());
    return emit.forEach(
      _noteRepository.getNotes(),
      onData: (data) {
        final filteredNotes = data
            .where(
              (note) =>
                  note.title.toLowerCase().contains(
                    event.query.toLowerCase(),
                  ) ||
                  Document.fromJson(
                    jsonDecode(note.content),
                  ).toPlainText().toLowerCase().contains(
                    event.query.toLowerCase(),
                  ),
            )
            .toList();
        return SearchNoteSuccess(filteredNotes);
      },
      onError: (error, _) => SearchNoteFailure(error.toString()),
    );
  }
}
