part of 'search_note_bloc.dart';

sealed class SearchNoteState extends Equatable {
  const SearchNoteState();

  @override
  List<Object> get props => [];
}

final class SearchNoteInitial extends SearchNoteState {}

final class SearchNoteLoading extends SearchNoteState {}

final class SearchNoteSuccess extends SearchNoteState {
  const SearchNoteSuccess(this.notes);

  final List<Note> notes;

  @override
  List<Object> get props => [notes];
}

final class SearchNoteFailure extends SearchNoteState {
  const SearchNoteFailure(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}
