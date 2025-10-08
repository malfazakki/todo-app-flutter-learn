import 'package:flutter/material.dart';
import 'package:todo_app/components/create_task_dialog.dart';
import 'package:todo_app/components/todo_item.dart';
import 'package:todo_app/data/database.dart';
import 'package:todo_app/model/todo_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Create an instance of the database
  final _db = ToDoDatabase();

  @override
  void initState() {
    // check whether this is the first time opening the app
    if (!_db.isDataInitialized()) {
      _db.createInitialData();
      _db.updateDatabase();
    } else {
      _db.loadData();
    }

    super.initState();
  }

  // Task Input Controller
  final _controller = TextEditingController();

  // Save the new task
  void saveNewTask() {
    if (_controller.text.trim().isEmpty) {
      return;
    }

    setState(() {
      _db.toDoList.add(ToDo(taskName: _controller.text, isCompleted: false));

      _controller.clear();
    });

    Navigator.of(context).pop();
    _db.updateDatabase();
  }

  // Create a new task
  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return CreateTaskDialog(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // Complete the task
  void completeTask(bool? value, int index) {
    setState(() {
      final task = _db.toDoList[index];
      task.isCompleted = value ?? false;
      _db.updateDatabase();
    });
  }

  // Delete the task
  void deleteTask(int index) {
    setState(() {
      _db.toDoList.removeAt(index);
    });
    _db.updateDatabase();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.yellow[200],
      appBar: _appBar(),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Colors.yellow.shade500,
        child: Icon(Icons.add, color: Colors.black87),
      ),
      body: ListView.builder(
        itemCount: _db.toDoList.length,
        itemBuilder: (context, index) {
          final task = _db.toDoList[index];
          return TodoItem(
            taskName: task.taskName,
            taskCompleted: task.isCompleted,
            onChanged: (value) => completeTask(value, index),
            deleteFunction: (context) => deleteTask(index),
          );
        },
      ),
    );
  }

  AppBar _appBar() {
    return AppBar(
      title: Center(
        child: Text(
          'TO DO APP',
          style: TextStyle(
            fontSize: 24.0,
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
            letterSpacing: 2.0,
            wordSpacing: 5.0,
          ),
        ),
      ),
      backgroundColor: Colors.yellow.shade500,
    );
  }
}
