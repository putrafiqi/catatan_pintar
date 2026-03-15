part of 'save_folder_bloc.dart';

sealed class SaveFolderEvent extends Equatable {
  const SaveFolderEvent();

  @override
  List<Object> get props => [];
}

final class SaveFolderNameChanged extends SaveFolderEvent {
  final String name;

  const SaveFolderNameChanged(this.name);

  @override
  List<Object> get props => [name];
}

final class SaveFolderSubmitted extends SaveFolderEvent {
  const SaveFolderSubmitted();
}
