part of 'folder_overview_bloc.dart';

sealed class FolderOverviewEvent extends Equatable {
  const FolderOverviewEvent();

  @override
  List<Object> get props => [];
}

final class FolderOverviewSubscriptionRequested extends FolderOverviewEvent {
  const FolderOverviewSubscriptionRequested();
}

final class FolderOverviewFolderDeleted extends FolderOverviewEvent {
  final int folderId;
  const FolderOverviewFolderDeleted(this.folderId);

  @override
  List<Object> get props => [folderId];
}
