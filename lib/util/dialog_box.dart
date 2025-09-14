import 'package:flutter/material.dart';
import 'package:todoapp/util/my_btn.dart';

class DialogBox extends StatelessWidget {
  VoidCallback onSave;
  VoidCallback onCancel;

  final controller;
   DialogBox({super.key, required this.controller, required this.onSave ,required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.blue[100],
      content: Container(
        height: 130,
        width: 110,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: controller,

              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add a new task",
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // save btn
                MyBtn(onPressed: onSave, text: "Save"),

                SizedBox(width: 4),
                // canceel btn
                MyBtn(onPressed: onCancel, text: "Cancel"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
