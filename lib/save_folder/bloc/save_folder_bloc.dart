import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'save_folder_event.dart';
part 'save_folder_state.dart';

class SaveFolderBloc extends Bloc<SaveFolderEvent, SaveFolderState> {
  final NoteRepository _noteRepository;
  SaveFolderBloc(this._noteRepository, {required Folder initialFolder})
    : super(SaveFolderState(folder: initialFolder)) {
    on<SaveFolderNameChanged>(_onSaveFolderNameChanged);
    on<SaveFolderSubmitted>(_onSaveFolderSubmitted);
  }

  void _onSaveFolderNameChanged(
    SaveFolderNameChanged event,
    Emitter<SaveFolderState> emit,
  ) {
    emit(state.copyWith(folder: state.folder.copyWith(name: event.name)));
  }

  Future<void> _onSaveFolderSubmitted(
    SaveFolderSubmitted event,
    Emitter<SaveFolderState> emit,
  ) async {
    if (state.folder == Folder.empty) return;
    await _noteRepository.saveFolder(state.folder);
  }
}
