import 'package:di_practice/framework/repository/contract/task_contract.dart';
import 'package:di_practice/framework/repository/task/task_model.dart';
import 'package:di_practice/objectbox.g.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: TaskContract)
class TaskRepository implements TaskContract {
  final Box<TaskModel> taskBox;

  TaskRepository(this.taskBox);

  @override
  Future<void> addTask(TaskModel taskObj) async {
    await taskBox.putAsync(taskObj);
  }

  @override
  Future<void> deleteTask(int id) async {
    await taskBox.removeAsync(id);
  }

  @override
  Future<List<TaskModel>> getAll(List<TaskModel> list) async {
    list = await taskBox.getAllAsync();
    return list;
  }

  @override
  Future<void> updateTask(int id, String title, bool isDone) async {
    TaskModel? taskObj = await taskBox.getAsync(id);
    if(taskObj!=null){
      taskObj.isDone = isDone;
      taskObj.title = title;
      await taskBox.putAsync(taskObj);
    }
  }
}