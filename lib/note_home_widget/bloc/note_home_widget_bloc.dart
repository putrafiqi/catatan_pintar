import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:home_widget/home_widget.dart';
import 'package:note_repository/note_repository.dart';

part 'note_home_widget_event.dart';
part 'note_home_widget_state.dart';

class NoteHomeWidgetBloc
    extends Bloc<NoteHomeWidgetEvent, NoteHomeWidgetState> {
  NoteHomeWidgetBloc(this._noteRepository) : super(NoteHomeWidgetInitial()) {
    on<NoteHomeWidgetStarted>(_onNoteHomeWidgetStarted);
  }
  static const String _androidWidgetName = 'NoteWidgetProvider';

  final NoteRepository _noteRepository;

  void _onNoteHomeWidgetStarted(
    NoteHomeWidgetStarted event,
    Emitter<NoteHomeWidgetState> emit,
  ) async {
    emit(NoteHomeWidgetLoading());
    return emit.onEach(
      _noteRepository.getNotes(),
      onData: (notes) async {
        
        final notesMap = notes
            .take(3)
            .map(
              (e) => {
                'id': e.id,
                'title': e.title,
                'content': Document.fromJson(
                  jsonDecode(e.content),
                ).toPlainText(),
                'folderId': e.folderId,
              },
            )
            .toList();

        final notesJsonStr = jsonEncode(notesMap);

        await HomeWidget.saveWidgetData<String>('recent_notes', notesJsonStr);
        await HomeWidget.updateWidget(name: _androidWidgetName);

        emit(NoteHomeWidgetSuccess());
      },
      onError: (_, _) => NoteHomeWidgetFailure(),
    );
  }
}
