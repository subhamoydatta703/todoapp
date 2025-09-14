import 'package:flutter/material.dart';
import 'package:hive/hive.dart' show Hive;
import 'package:todoapp/data/database.dart';
import 'package:todoapp/util/dialog_box.dart';
import 'package:todoapp/util/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _myBox = Hive.box('mybox');
  TodoDB db = TodoDB();

  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (_myBox.get("TODOLIST") == null) {
      db.initData();
    } else {
      db.loadData();
    }
  }

  void SaveNewTask() {
    setState(() {
      db.todoList.add([controller.text, false]);
      controller.clear();
      Navigator.of(context).pop();
    });
    db.updateDB();
  }

  void checkboxChanged(bool? value, int index) {
    setState(() {
      db.todoList[index][1] = !db.todoList[index][1];
    });
    db.updateDB();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: controller,
          onSave: SaveNewTask,
          onCancel: () {
            Navigator.of(context).pop();
            db.updateDB();
          },
        );
      },
    );
  }

  void delTask(int index) {
    setState(() {
      db.todoList.removeAt(index);
      db.updateDB();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey[50],
      appBar: AppBar(
        title: Text(
          "Your TODO",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
        backgroundColor: Colors.blue[200],
      ),
      body: ListView.builder(
        itemCount: db.todoList.length,
        itemBuilder: (context, index) => TodoTile(
          taskName: db.todoList[index][0],
          taskCompleted: db.todoList[index][1],
          onChanged: (value) {
            checkboxChanged(value, index);
          },
          delFunction: (context) {
            delTask(index);
          },
        ),
        // children: [
        //   TodoTile(
        //     taskName: "New task",
        //     taskCompleted: true,
        //     onChanged: (p0) {},
        //   ),
        // ],
      ),
    );
  }
}
