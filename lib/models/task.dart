import 'package:cloud_firestore/cloud_firestore.dart';

class Task {
  final String id;
  final String name;
  final bool isCompleted;
  final List<String> subtasks;

  Task({
    required this.id,
    required this.name,
    this.isCompleted = false,
    this.subtasks = const [],
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'isCompleted': isCompleted,
      'subtasks': subtasks,
    };
  }

  factory Task.fromMap(String id, Map<String, dynamic> map) {
    return Task(
      id: id,
      name: map['name'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
      subtasks: List<String>.from(map['subtasks'] ?? []),
    );
  }

  Task copyWith({String? name, bool? isCompleted, List<String>? subtasks}) {
    return Task(
      id: id,
      name: name ?? this.name,
      isCompleted: isCompleted ?? this.isCompleted,
      subtasks: subtasks ?? this.subtasks,
    );
  }
}
