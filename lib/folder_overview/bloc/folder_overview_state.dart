part of 'folder_overview_bloc.dart';

enum FolderOverviewStatus { initial, loading, success, failure }

final class FolderOverviewState extends Equatable {
  final List<Folder> folders;
  final FolderOverviewStatus status;
  final String? errorMessage;

  const FolderOverviewState({
    this.folders = const [],
    this.status = FolderOverviewStatus.initial,
    this.errorMessage,
  });

  FolderOverviewState copyWith({
    List<Folder>? folders,
    FolderOverviewStatus? status,
    String? errorMessage,
  }) {
    return FolderOverviewState(
      folders: folders ?? this.folders,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [folders, status, errorMessage];
}
