import 'package:equatable/equatable.dart';

class Folder extends Equatable {
  const Folder({
    this.id,
    required this.name,
  }) : assert(
         id == null || id > 0,
         'id must be greater than 0 or must be null',
       );

  final int? id;

  final String name;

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

  @override
  List<Object?> get props => [id, name];

  @override
  bool? get stringify => true;
}
