import 'package:objectbox/objectbox.dart';

@Entity()
class TaskModel {
  @Id()
  int id;
  String title;
  bool isDone;

  TaskModel({this.id = 0, required this.title, required this.isDone});
}