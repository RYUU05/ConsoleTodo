import 'package:task_manager/enums/task_status.dart';

class Task {
  final String id;
  final String title;
  final String? description;
  final TaskStatus status;

  Task({
    required this.id,
    required this.title,
    this.description,
    required this.status,
  });

  Task copyWith({String? title, String? description, TaskStatus? status}) {
    return Task(
      id: id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
    );
  }
}
