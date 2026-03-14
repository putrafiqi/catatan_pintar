import 'package:equatable/equatable.dart';

/// {@template folder}
///  A simple folder model.
/// {@endtemplate}
class Folder extends Equatable {
  /// {@macro folder}
  const Folder({
    this.id,
    required this.title,
  }) : assert(id == null || id > 0, 'id must be greater than 0');

  final int? id;
  final String title;

  static const empty = Folder(title: '');

  factory Folder.fromMap(Map<String, dynamic> map) {
    return Folder(
      id: map['id'] as int?,
      title: map['title'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
    };
  }

  Folder copyWith({
    int? id,
    String? title,
  }) {
    return Folder(
      id: id ?? this.id,
      title: title ?? this.title,
    );
  }

  @override
  List<Object?> get props => [id, title];

  @override
  bool? get stringify => true;
}
