part of 'save_folder_bloc.dart';

final class SaveFolderState extends Equatable {
  final Folder folder;

  const SaveFolderState({
    required this.folder,
  });

  SaveFolderState copyWith({
    Folder? folder,
  }) {
    return SaveFolderState(
      folder: folder ?? this.folder,
    );
  }

  @override
  List<Object> get props => [folder];
}
