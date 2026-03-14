part of 'save_folder_bloc.dart';

sealed class SaveFolderEvent extends Equatable {
  const SaveFolderEvent();

  @override
  List<Object> get props => [];
}

final class SaveFolderTitleChanged extends SaveFolderEvent {
  final String title;

  const SaveFolderTitleChanged(this.title);

  @override
  List<Object> get props => [title];
}

final class SaveFolderSubmitted extends SaveFolderEvent {
  const SaveFolderSubmitted();
}
