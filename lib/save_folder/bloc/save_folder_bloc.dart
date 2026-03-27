import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_repository/note_repository.dart';

part 'save_folder_event.dart';
part 'save_folder_state.dart';

class SaveFolderBloc extends Bloc<SaveFolderEvent, SaveFolderState> {
  SaveFolderBloc(this._noteRepository)
    : super(
        SaveFolderState(
          name: '',
          status: SaveFolderStatus.initial,
        ),
      ) {
    on<SaveFolderInitialized>(_onSaveFolderInitialized);
    on<SaveFolderNameChanged>(_onSaveFolderNameChanged);
    on<SaveFolderSubmitted>(_onSaveFolderSubmitted);
  }

  final NoteRepository _noteRepository;

  void _onSaveFolderInitialized(
    SaveFolderInitialized event,
    Emitter<SaveFolderState> emit,
  ) async {
    if (event.id == null) {
      emit(
        state.copyWith(folder: null, status: SaveFolderStatus.initialSuccess),
      );
      return;
    }

    final result = await _noteRepository.getFolder(event.id!);

    return switch (result) {
      Success(value: final folder) => emit(
        state.copyWith(
          name: folder.name,
          folder: folder,
          status: SaveFolderStatus.initialSuccess,
        ),
      ),
      Failure() => emit(
        state.copyWith(
          folder: null,
          status: SaveFolderStatus.initialFailure,
        ),
      ),
    };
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
    final isEmptyFolder = state.name.trim().isEmpty;

    if (state.isNewFolder) {
      if (isEmptyFolder) return;
      await _createFolder(emit);
    } else {
      if (isEmptyFolder) {
        await _deleteFolder(emit);
      } else {
        await _updateFolder(emit);
      }
    }
  }

  Future<void> _createFolder(Emitter<SaveFolderState> emit) async {
    emit(state.copyWith(status: SaveFolderStatus.loading));

    final result = await _noteRepository.addFolder(state.name);

    final nextState = switch (result) {
      Success(value: final folder) => state.copyWith(
        folder: folder,
        name: folder.name,
        status: SaveFolderStatus.success,
      ),
      Failure() => state.copyWith(
        errorMessage: 'Failed to create folder, please try again.',
        status: SaveFolderStatus.failure,
      ),
    };

    emit(nextState);
  }

  Future<void> _updateFolder(Emitter<SaveFolderState> emit) async {
    emit(state.copyWith(status: SaveFolderStatus.loading));

    final result = await _noteRepository.updateFolder(
      state.folder!.id,
      name: state.name,
    );

    final nextState = switch (result) {
      Success(value: final folder) => state.copyWith(
        folder: folder,
        name: folder.name,
        status: SaveFolderStatus.success,
      ),
      Failure() => state.copyWith(
        errorMessage: 'Failed to update folder, please try again.',
        status: SaveFolderStatus.failure,
      ),
    };

    emit(nextState);
  }

  Future<void> _deleteFolder(Emitter<SaveFolderState> emit) async {
    emit(state.copyWith(status: SaveFolderStatus.loading));

    final result = await _noteRepository.deleteFolder(state.folder!.id);

    final nextState = switch (result) {
      Success() => state.copyWith(
        folder: null,
        name: '',
        status: SaveFolderStatus.success,
      ),
      Failure() => state.copyWith(
        errorMessage: 'Failed to delete folder, please try again.',
        status: SaveFolderStatus.failure,
      ),
    };

    emit(nextState);
  }
}
