import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'dart:async';
import 'tasks_list.dart';
import '../logic/task.dart';
import '../user.dart';

class IOManager {
  static Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> get _getSaveFile async {
    final path = await _localPath;
    return File('$path/completed_tasks.txt');
  }

  static Future<void> getCompletedTasks() async {
    final completedTasks = <Task>[];

    try {
      final file = await _getSaveFile;
      final contents = await file.readAsLines();

      for (final description in contents) {
        for (final task in TasksList.tasks) {
          if (description == task.description) {
            completedTasks.add(task);
          }
        }
      }

      User.completedTasks = completedTasks;
    } catch (e) {
      print('Failed to load completed tasks: $e');
    }
  }

  static void saveCompletedTasks() async {
    File file = await _getSaveFile;
    String tasksToWrite = '';

    List<Task> tasks = User.completedTasks;

    for (int i = 0; i < tasks.length; i++) {
      tasksToWrite += tasks[i].description;
      if (i != tasks.length - 1) tasksToWrite += '\n';
    }

    print(tasksToWrite);
    file.writeAsString(tasksToWrite, mode: FileMode.writeOnly);
  }
}
