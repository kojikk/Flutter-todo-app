
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TaskWidget extends StatelessWidget{
  final String title;
  final bool isCompleted;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskWidget({
    super.key,
    required this.title,
    required this.isCompleted,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(motion: ScrollMotion(), 
      children: [
        SlidableAction(
          onPressed: (context) => onDelete(),
          backgroundColor: Colors.red,
          icon: Icons.delete,
        ),
      ]),
      child: ListTile(
        tileColor: Colors.amberAccent,
        shape: BoxBorder.all(color: Colors.black),
        title: Text(
          title,
          style: TextStyle(
            decoration: isCompleted ? TextDecoration.lineThrough : null,
            decorationThickness: 2,
          ),
        ),
        leading: Checkbox(
          value: isCompleted,
          onChanged: (value) => onToggle(),
        ),
      ),
    );
  }


}