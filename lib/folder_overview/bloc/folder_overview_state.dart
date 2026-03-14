part of 'folder_overview_bloc.dart';

enum FolderOverviewStatus { initial, loading, success, failure }

final class FolderOverviewState extends Equatable {
  final List<Folder> folders;
  final FolderOverviewStatus status;

  const FolderOverviewState({
    this.folders = const [],
    this.status = FolderOverviewStatus.initial,
  });

  FolderOverviewState copyWith({
    List<Folder>? folders,
    FolderOverviewStatus? status,
  }) {
    return FolderOverviewState(
      folders: folders ?? this.folders,
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [folders, status];
}
