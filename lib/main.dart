import 'package:flutter/material.dart';
import 'package:secure_todo_app/bloc/todo_event.dart';
import 'package:secure_todo_app/repo/task_repository.dart';
import 'package:secure_todo_app/bloc/todo_state.dart';
import 'package:secure_todo_app/screens/auth_screen.dart';
import 'package:secure_todo_app/screens/todo_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:secure_todo_app/bloc/todo_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TodoBloc(TaskRepository()),
      child: MaterialApp(
        title: 'Secure Todo',
        home: const TodoScreen(),
      ),
    );  
  }
  
}



