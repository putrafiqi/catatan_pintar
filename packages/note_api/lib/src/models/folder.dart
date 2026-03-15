import 'package:equatable/equatable.dart';

/// {@template folder}
///  A simple folder model.
/// {@endtemplate}
class Folder extends Equatable {
  /// {@macro folder}
  const Folder({
    this.id,
    required this.name,
  }) : assert(id == null || id > 0, 'id must be greater than 0');

  final int? id;
  final String name;

  static const empty = Folder(name: '');

  factory Folder.fromMap(Map<String, dynamic> map) {
    return Folder(
      id: map['id'] as int?,
      name: map['name'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
    };
  }

  Folder copyWith({
    int? id,
    String? name,
  }) {
    return Folder(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }

  @override
  List<Object?> get props => [id, name];

  @override
  bool? get stringify => true;
}
