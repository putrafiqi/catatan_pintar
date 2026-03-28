part of 'note_home_widget_bloc.dart';

sealed class NoteHomeWidgetEvent extends Equatable {
  const NoteHomeWidgetEvent();

  @override
  List<Object> get props => [];
}

final class NoteHomeWidgetStarted extends NoteHomeWidgetEvent {
  const NoteHomeWidgetStarted();
}
