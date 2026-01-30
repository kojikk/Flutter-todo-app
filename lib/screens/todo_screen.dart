import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:secure_todo_app/bloc/todo_bloc.dart';
import 'package:secure_todo_app/bloc/todo_state.dart';
import 'package:secure_todo_app/bloc/todo_event.dart';
import 'package:secure_todo_app/widgets/task_widget.dart';
import 'package:secure_todo_app/widgets/text_input_widget.dart';
import 'package:secure_todo_app/models/task.dart';

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  Widget build(BuildContext context){
    return BlocBuilder<TodoBloc, TodoState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Secure Todo'),
          ),
          body: Stack(
            children: [
               Center(
                child: Column(
                  children: [
                    switch (state.runtimeType) {
                      TodoInitial => const Text('Инициализация...'),
                      TodoLoading => const CircularProgressIndicator(),
                      TodoLoaded => ()  {
                        return Column(
                          children: [
                            for (Task task in (state as TodoLoaded).tasks)
                              Stack(
                                children: [
                                  TaskWidget(
                                    title: task.title,
                                    isCompleted: task.isCompleted,
                                    onToggle: (){
                                      context.read<TodoBloc>().add(ToggleTask(id: task.id));
                                    },
                                    onDelete: (){
                                      context.read<TodoBloc>().add(DeleteTask(id: task.id));
                                    },
                                  ),
                              SizedBox(height: 80),
                              ]
                          )
                      ],
                    );
                  }(),
                  TodoError => Text(
                      'Ошибка: ${(state as TodoError).message}',
                      style: const TextStyle(color: Colors.red),
                    ),
                  _ => const SizedBox.shrink(),
                },
              ] 
            )
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: FloatingActionButton(onPressed: () async {
                final String? title = await TextInputDialog(title: 'Добавить задачу', hintText: 'Введите название задачи').show(context);
                if (title != null && title.isNotEmpty) {
                  context.read<TodoBloc>().add(AddTask(title: title));
                }
              }, child: const Icon(Icons.add))
            ),
          
            ],
          ) 
        );
      },
    );
  }
}