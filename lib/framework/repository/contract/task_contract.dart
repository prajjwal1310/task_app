import 'package:di_practice/framework/repository/task/task_model.dart';

abstract class TaskContract {
  Future<List<TaskModel>> getAll(List<TaskModel> list);

  Future<void> deleteTask(int id);

  Future<void> updateTask(int id, String title, bool isDone);

  Future<void> addTask(TaskModel obj);
}