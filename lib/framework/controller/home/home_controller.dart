import 'package:di_practice/framework/di/injectors.dart';
import 'package:di_practice/framework/repository/contract/task_contract.dart';
import 'package:di_practice/framework/repository/task/task_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';

final homeProviderController = ChangeNotifierProvider((ref) {
  return getIt<HomeController>();
});

@injectable
class HomeController extends ChangeNotifier {
  final TaskContract taskContractObj;

  HomeController(this.taskContractObj);

  List<TaskModel> allTasks = [];
  bool isCompleted = false;

  void toggleSwitch() {
    isCompleted = !isCompleted;
    notifyListeners();
  }

  void resetSwitch() {
    isCompleted = false;
    notifyListeners();
  }

  void getAllTasks() async {
    allTasks = await taskContractObj.getAll(allTasks);
    notifyListeners();
  }

  void deleteTasks(int id) async {
    await taskContractObj.deleteTask(id);
    getAllTasks();
  }

  void updateTasks(int id, String title, bool isDone) async {
    await taskContractObj.updateTask(id, title, isDone);
    getAllTasks();
  }

  void addTasks(TaskModel obj) async {
    await taskContractObj.addTask(obj);
    getAllTasks();
  }
}