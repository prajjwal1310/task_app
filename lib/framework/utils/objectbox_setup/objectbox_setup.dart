import 'package:di_practice/objectbox.g.dart';
import 'package:injectable/injectable.dart';
import 'package:di_practice/framework/repository/task/task_model.dart';

@module
abstract class ObjectBoxModule {

  @preResolve
  @singleton
  Future<Store> get store async {
    return await openStore();
  }

  @singleton
  Box<TaskModel> taskBox(Store store) {
    return store.box<TaskModel>();
  }
}