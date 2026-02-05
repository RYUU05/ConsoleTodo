import 'package:task_manager/enums/task_status.dart';
import 'package:task_manager/models/task_model.dart';

class TaskService {
  final List<Task> tasks = [];
  int lastId = 0;

  List<Task> getTasks() {
    return tasks;
  }

  Task? findTask(String id) {
    try {
      return tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  void addTask(String title, {String? description}) {
    lastId++;
    final task = Task(
      id: lastId.toString(),
      title: title,
      description: description,
      status: TaskStatus.todo,
    );
    tasks.add(task);
  }

  void updateStatus(String id, TaskStatus newStatus) {
    final index = tasks.indexWhere((task) => task.id == id);
    if (index != -1) {
      tasks[index] = tasks[index].copyWith(status: newStatus);
    }
  }

  void deleteTask(String id) {
    tasks.removeWhere((task) => task.id == id);
  }
}
