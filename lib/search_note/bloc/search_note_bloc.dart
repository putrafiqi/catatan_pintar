import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:note_repository/note_repository.dart';

part 'search_note_event.dart';
part 'search_note_state.dart';

class SearchNoteBloc extends Bloc<SearchNoteEvent, SearchNoteState> {
  final NoteRepository _noteRepository;
  SearchNoteBloc(this._noteRepository, {String? query})
    : super(SearchNoteState(query: query ?? '')) {
    on<SearchNoteSubscriptionRequested>(_searchNoteSubscriptionRequested);
    on<SearchNoteQueryChanged>(_searchNoteQueryChanged);
  }

  Future<void> _searchNoteSubscriptionRequested(
    SearchNoteSubscriptionRequested event,
    Emitter<SearchNoteState> emit,
  ) async {
    emit(state.copyWith(status: SearchNoteStatus.loading));
    return emit.forEach(
      _noteRepository.getNotes(),
      onData: (data) =>
          state.copyWith(notes: data, status: SearchNoteStatus.success),
      onError: (error, _) => state.copyWith(status: SearchNoteStatus.failure),
    );
  }

  Future<void> _searchNoteQueryChanged(
    SearchNoteQueryChanged event,
    Emitter<SearchNoteState> emit,
  ) async {
    emit(state.copyWith(query: event.query));
  }
}
