import 'package:equatable/equatable.dart';

class Folder extends Equatable {
  const Folder({
    required this.id,
    required this.name,
  });

  final int id;

  final String name;

  factory Folder.fromMap(Map<String, dynamic> map) {
    return Folder(
      id: map['id'] as int,
      name: map['name'] as String,
    );
  }

  @override
  List<Object> get props => [id, name];

  @override
  bool? get stringify => true;
}
