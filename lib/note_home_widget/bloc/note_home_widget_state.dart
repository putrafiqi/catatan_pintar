part of 'note_home_widget_bloc.dart';

sealed class NoteHomeWidgetState extends Equatable {
  const NoteHomeWidgetState();

  @override
  List<Object> get props => [];
}

final class NoteHomeWidgetInitial extends NoteHomeWidgetState {}

final class NoteHomeWidgetLoading extends NoteHomeWidgetState {}

final class NoteHomeWidgetSuccess extends NoteHomeWidgetState {}

final class NoteHomeWidgetFailure extends NoteHomeWidgetState {}
