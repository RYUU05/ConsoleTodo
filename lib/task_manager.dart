import 'dart:io';

import 'package:task_manager/enums/task_status.dart';
import 'package:task_manager/services/task_service.dart';

void toDo() {
  final service = TaskService();
  while (true) {
    print('Welcome to my To Do List');
    print('1) Show All Tasks');
    print('2) Find Task By Id');
    print('3) Add Task');
    print('4) Change Task status');
    print('5) Delete a Task');
    print('0) Exit');

    final input = stdin.readLineSync() ?? '';
    switch (input) {
      case '1':
        print('All Tasks');
        final tasks = service.getTasks();
        if (tasks.isEmpty) {
          print('You do not have tasks');
        } else {
          for (var task in tasks) {
            print(
              '${task.id} - task | title: ${task.title} | description: ${task.description} | status: ${task.status}',
            );
          }
        }
        break;
      case '2':
        print('Enter id to finad task: ');
        final id = stdin.readLineSync();
        final task = service.findTask(id.toString());
        if (task == null) {
          print('task aint finded!');
        } else {
          print(
            '${task.id} - task | title: ${task.title} | description: ${task.description} | status: ${task.status}',
          );
        }
      case '3':
        print('Enter task title:');
        final title = stdin.readLineSync() ?? '';
        print('Enter task description:');
        final description = stdin.readLineSync();
        service.addTask(title, description: description);
        print('task added succesfully!');
      case '4':
        print('Enter id to change status: ');
        final id = stdin.readLineSync();
        print(
          'Choose the status: \n'
          '1)To Do\n'
          '2)In progress\n'
          '3)Done',
        );
        final status = stdin.readLineSync();
        TaskStatus? newStatus;
        switch (status) {
          case '1':
            newStatus = TaskStatus.todo;
            break;
          case '2':
            newStatus = TaskStatus.inProgress;
            break;
          case '3':
            newStatus = TaskStatus.done;
            break;
        }
        if (newStatus != null && id != null) {
          service.updateStatus(id, newStatus);
          print('status updated!');
        } else {
          print('Something wrong');
        }
      case '5':
        print('Enter task id: ');
        final taskId = stdin.readLineSync();
        service.deleteTask(taskId.toString());
        print('task deleted succesfully!');
      case '0':
        print('looking forward to see you again!');
        return;
      default:
        print('You pick wrong number. Try again');
    }
  }
}
