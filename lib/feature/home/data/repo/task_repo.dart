import 'package:hive/hive.dart';
import 'package:myapp/feature/home/data/model/task_model.dart';

class TaskRepository {
  final Box<TaskModel> box;

  TaskRepository(this.box);

  List<TaskModel> getTasks() => box.values.toList();

  void addTask(TaskModel task) => box.add(task);

  void updateTask(TaskModel task) => task.save();

  void deleteTask(TaskModel task) => task.delete();
}
