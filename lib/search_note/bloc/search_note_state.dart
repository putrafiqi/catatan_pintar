part of 'search_note_bloc.dart';

enum SearchNoteStatus { initial, loading, success, failure }

final class SearchNoteState extends Equatable {
  const SearchNoteState({
    this.query = '',
    List<Note> notes = const [],
    this.status = SearchNoteStatus.initial,
  }) : _notes = notes;

  final String query;
  final List<Note> _notes;
  final SearchNoteStatus status;

  List<Note> get notes {
    if (query.isEmpty) {
      return _notes;
    }
    return _notes
        .where(
          (note) =>
              note.title.toLowerCase().contains(query.toLowerCase()) ||
              Document.fromJson(
                jsonDecode(note.content),
              ).toPlainText().toLowerCase().contains(query.toLowerCase()),
        )
        .toList();
  }

  SearchNoteState copyWith({
    String? query,
    List<Note>? notes,
    SearchNoteStatus? status,
  }) {
    return SearchNoteState(
      query: query ?? this.query,
      notes: notes ?? _notes,
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [query, _notes, status];
}
