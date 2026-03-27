part of 'save_folder_bloc.dart';

enum SaveFolderStatus {
  initial,
  initialSuccess,
  initialFailure,
  loading,
  success,
  failure,
}

final class SaveFolderState extends Equatable {
  final Folder? folder;
  final String name;
  final SaveFolderStatus status;
  final String? errorMessage;

  bool get isNewFolder => folder == null;

  const SaveFolderState({
    this.folder,
    required this.name,
    required this.status,
    this.errorMessage,
  });

  SaveFolderState copyWith({
    Folder? folder,
    SaveFolderStatus? status,
    String? name,
    String? errorMessage,
  }) {
    return SaveFolderState(
      folder: folder ?? this.folder,
      status: status ?? this.status,
      name: name ?? this.name,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [folder, status, name, errorMessage];
}
