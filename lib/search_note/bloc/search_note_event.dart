part of 'search_note_bloc.dart';

sealed class SearchNoteEvent extends Equatable {
  const SearchNoteEvent();

  @override
  List<Object> get props => [];
}

final class SearchNoteSubscriptionRequested extends SearchNoteEvent {
  const SearchNoteSubscriptionRequested();
}

final class SearchNoteQueryChanged extends SearchNoteEvent {
  const SearchNoteQueryChanged(this.query);

  final String query;

  @override
  List<Object> get props => [query];
}
