import 'package:equatable/equatable.dart';

class LocalNoteDataSourceException extends Equatable implements Exception {
  const LocalNoteDataSourceException([
    this.message = 'An unknown error occurred',
  ]);

  final String message;

  @override
  List<Object> get props => [message];

  @override
  bool? get stringify => true;
}

class NotFoundNoteException extends LocalNoteDataSourceException {
  const NotFoundNoteException([super.message = 'Note not found']);
}

class NotFoundFolderException extends LocalNoteDataSourceException {
  const NotFoundFolderException([super.message = 'Folder not found']);
}
