import 'package:di_practice/framework/di/injectors.dart';
import 'package:di_practice/framework/repository/task/task_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:di_practice/objectbox.g.dart';
import 'package:injectable/injectable.dart';

final homeProviderController = ChangeNotifierProvider((ref) {
  return getIt<HomeController>();
});

@injectable
class HomeController extends ChangeNotifier {
  final Box<TaskModel> taskBox;

  HomeController(this.taskBox);

  List<TaskModel> allTasks = [];
  bool isCompleted = false;

  void toggleSwitch(){
    isCompleted = !isCompleted;
    notifyListeners();
  }

  void resetSwitch(){
    isCompleted = false;
    notifyListeners();
  }

  void getAllTasks() async {
    allTasks = await taskBox.getAllAsync();
    notifyListeners();
  }

  void deleteTasks(int id) async {
    await taskBox.removeAsync(id);
    getAllTasks();
  }

  void updateTasks(int id, String title, bool isDone) async {
    TaskModel? taskObj = await taskBox.getAsync(id);
    if (taskObj != null) {
      taskObj.isDone = isDone;
      taskObj.title = title;
      await taskBox.putAsync(taskObj);
    }
    getAllTasks();
  }

  void addTasks(TaskModel obj) async {
    await taskBox.putAsync(obj);
    getAllTasks();
  }
}