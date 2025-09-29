import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String id;
  final String text;
  final DateTime createdAt;

  const Task({
    required this.id,
    required this.text,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, text, createdAt];

  Task copyWith({
    String? id,
    String? text,
    DateTime? createdAt,
  }) {
    return Task(
      id: id ?? this.id,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
