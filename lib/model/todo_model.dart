import 'package:hive/hive.dart';

part 'todo_model.g.dart';

@HiveType(typeId: 0)
class ToDo extends HiveObject {
  @HiveField(0)
  String taskName;

  @HiveField(1)
  bool isCompleted;

  ToDo({required this.taskName, required this.isCompleted});
}
