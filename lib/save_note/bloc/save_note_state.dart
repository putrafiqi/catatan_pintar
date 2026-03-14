part of 'save_note_bloc.dart';

final class SaveNoteState extends Equatable {
  final Note note;

  const SaveNoteState({
    required this.note,
  });

  SaveNoteState copyWith({
    Note? note,
  }) {
    return SaveNoteState(
      note: note ?? this.note,
    );
  }

  @override
  List<Object?> get props => [note];
}
