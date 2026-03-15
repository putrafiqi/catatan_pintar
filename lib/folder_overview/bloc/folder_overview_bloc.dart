import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'folder_overview_event.dart';
part 'folder_overview_state.dart';

class FolderOverviewBloc
    extends Bloc<FolderOverviewEvent, FolderOverviewState> {
  FolderOverviewBloc(this._noteRepository)
    : super(const FolderOverviewState()) {
    on<FolderOverviewSubscriptionRequested>(
      _onFolderOverviewSubscriptionRequested,
    );
    on<FolderOverviewFolderDeleted>(
      _onFolderOverviewFolderDeleted,
    );
  }

  final INoteRepository _noteRepository;

  void _onFolderOverviewFolderDeleted(
    FolderOverviewFolderDeleted event,
    Emitter<FolderOverviewState> emit,
  ) async {
    final result = await _noteRepository.deleteFolder(event.folderId);
    return switch (result) {
      Success() => emit(state.copyWith(status: FolderOverviewStatus.success)),
      Failure() => emit(
        state.copyWith(
          errorMessage: 'Failed to delete folder, please try again.',
          status: FolderOverviewStatus.failure,
        ),
      ),
    };
  }

  Future<void> _onFolderOverviewSubscriptionRequested(
    FolderOverviewSubscriptionRequested event,
    Emitter<FolderOverviewState> emit,
  ) async {
    emit(state.copyWith(status: FolderOverviewStatus.loading));

    await emit.forEach<List<Folder>>(
      _noteRepository.getFolders(),
      onData: (folders) => state.copyWith(
        folders: folders,
        status: FolderOverviewStatus.success,
      ),
      onError: (_, _) => state.copyWith(
        errorMessage: 'Failed to load folders, please try again.',
        status: FolderOverviewStatus.failure,
      ),
    );
  }
}
