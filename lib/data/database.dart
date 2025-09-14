import 'package:hive/hive.dart';

class TodoDB {
  List todoList = [];

  final _myBox = Hive.box('mybox');

  void initData() {
    todoList = [
      ["First", true],
      ["Second", false],
    ];

    
  }

  void loadData() {todoList = _myBox.get("TODOLIST");}

  void updateDB() {_myBox.put("TODOLIST", todoList);}
}
