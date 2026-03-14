import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:note_api/note_api.dart';
import 'package:note_repository/note_repository.dart';

part 'folder_overview_event.dart';
part 'folder_overview_state.dart';

class FolderOverviewBloc
    extends Bloc<FolderOverviewEvent, FolderOverviewState> {
  final NoteRepository _noteRepository;
  FolderOverviewBloc(this._noteRepository)
    : super(const FolderOverviewState()) {
    on<FolderOverviewSubscriptionRequested>(
      _onFolderOverviewSubscriptionRequested,
    );
    on<FolderOverviewFolderDeleted>(
      _onFolderOverviewFolderDeleted,
    );
  }

  void _onFolderOverviewFolderDeleted(
    FolderOverviewFolderDeleted event,
    Emitter<FolderOverviewState> emit,
  ) async {
    await _noteRepository.deleteFolder(event.folderId);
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
      onError: (_, _) => state.copyWith(status: FolderOverviewStatus.failure),
    );
  }
}
