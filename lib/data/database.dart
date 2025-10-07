import 'package:hive/hive.dart';
import 'package:todo_app/model/todo_model.dart';

class ToDoDatabase {
  // list of todo tasks
  List<ToDo> toDoList = [];

  // reference to the box
  final Box<ToDo> _myBox = Hive.box<ToDo>('mybox');

  // Check if the box empty
  bool isDataInitialized() {
    return _myBox.isNotEmpty;
  }

  // create initialization data
  void createInitialData() {
    toDoList = [
      ToDo(taskName: 'Make Tutorial', isCompleted: false),
      ToDo(taskName: 'Do Exercise', isCompleted: false),
      ToDo(taskName: 'Read a book', isCompleted: true),
      ToDo(taskName: 'Go for a walk', isCompleted: false),
    ];
  }

  // load the data from database
  void loadData() {
    toDoList = _myBox.values.toList();
  }

  // update the database
  void updateDatabase() {
    _myBox.clear();
    _myBox.putAll(toDoList.asMap());
  }
}
