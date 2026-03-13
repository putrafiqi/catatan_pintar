import 'package:equatable/equatable.dart';

/// {@template folder}
///  A simple folder model.
/// {@endtemplate}
class Folder extends Equatable {
  /// {@macro folder}
  const Folder({
    required this.id,
    required this.title,
  });

  final int id;
  final String title;

  factory Folder.fromMap(Map<String, dynamic> map) {
    return Folder(
      id: map['id'] as int,
      title: map['title'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
    };
  }

  @override
  List<Object> get props => [id, title];

  @override
  bool? get stringify => true;
}
