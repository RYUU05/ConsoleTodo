enum TaskStatus { todo, inProgress, done }

extension TaskStatusX on TaskStatus {
  String get title {
    switch (this) {
      case TaskStatus.todo:
        return 'To Do';
      case TaskStatus.inProgress:
        return 'task in progress';
      case TaskStatus.done:
        return 'task in done';
    }
  }
}
