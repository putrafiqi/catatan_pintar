part of 'save_folder_bloc.dart';

sealed class SaveFolderEvent extends Equatable {
  const SaveFolderEvent();

  @override
  List<Object?> get props => [];
}

final class SaveFolderInitialized extends SaveFolderEvent {
  const SaveFolderInitialized({this.id});

  final int? id;

  @override
  List<Object?> get props => [id];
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
