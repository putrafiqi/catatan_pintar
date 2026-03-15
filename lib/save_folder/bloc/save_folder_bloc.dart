import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'save_folder_event.dart';
part 'save_folder_state.dart';

class SaveFolderBloc extends Bloc<SaveFolderEvent, SaveFolderState> {
  final INoteRepository _noteRepository;
  SaveFolderBloc(this._noteRepository, {Folder? initialFolder})
    : super(
        SaveFolderState(
          folder: initialFolder,
          name: initialFolder?.name ?? '',
          status: SaveFolderStatus.initial,
        ),
      ) {
    on<SaveFolderNameChanged>(_onSaveFolderNameChanged);
    on<SaveFolderSubmitted>(_onSaveFolderSubmitted);
  }

  void _onSaveFolderNameChanged(
    SaveFolderNameChanged event,
    Emitter<SaveFolderState> emit,
  ) {
    emit(
      state.copyWith(
        name: event.name,
      ),
    );
  }

  Future<void> _onSaveFolderSubmitted(
    SaveFolderSubmitted event,
    Emitter<SaveFolderState> emit,
  ) async {
    emit(state.copyWith(status: SaveFolderStatus.loading));

    if (state.isNewFolder) {
      final result = await _noteRepository.addFolder(state.name);
      
      return switch (result) {
        Success(value: final folder) => emit(
          state.copyWith(
            folder: folder,
            name: folder.name,
            status: SaveFolderStatus.success,
          ),
        ),
        Failure() => emit(
          state.copyWith(
            errorMessage: 'Failed to save folder, please try again.',
            status: SaveFolderStatus.failure,
          ),
        ),
      };
    } else {
      final result = await _noteRepository.updateFolder(
        state.folder!.id!,
        name: state.name,
      );
      return switch (result) {
        Success(value: final folder) => emit(
          state.copyWith(
            folder: folder,
            name: folder.name,
            status: SaveFolderStatus.success,
          ),
        ),
        Failure() => emit(
          state.copyWith(
            errorMessage: 'Failed to save folder, please try again.',
            status: SaveFolderStatus.failure,
          ),
        ),
      };
    }
  }
}
