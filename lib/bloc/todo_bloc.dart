import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../repo/task_repository.dart';
import '../models/task.dart';
import 'todo_event.dart';
import 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TaskRepository _repository;


  TodoBloc(this._repository) : super(const TodoInitial()) {
    on<LoadTasks>(_onLoadTasks);
    on<AddTask>(_onAddTask);
    on<ToggleTask>(_onToggleTask);
    on<DeleteTask>(_onDeleteTask);
    add(const LoadTasks());
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TodoState> emit) async {
    emit(const TodoLoading());
    try {
      final tasks = await _repository.loadTasks();
      emit(TodoLoaded(tasks: tasks));
    } catch (e) {
      emit(TodoError(message: e.toString()));
    }
  }

  Future<void> _onAddTask(AddTask event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;
      final currentTasks = currentState.tasks;

      final newId = currentTasks.isNotEmpty
          ? currentTasks.map((task) => task.id).reduce((a, b) => a > b ? a : b) + 1
          : 1;

      final newTask = Task(
        id: newId,
        title: event.title,
      );

      final updatedTasks = List<Task>.from(currentTasks)..add(newTask);
      
      await _repository.saveTasks(updatedTasks);
      emit(TodoLoaded(tasks: updatedTasks));
    }
  }

  Future<void> _onToggleTask(ToggleTask event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;

      final updatedTasks = currentState.tasks.map((task) {
        if (task.id == event.id) {
          return task.toggleCompleted();
        }
        return task;
      }).toList();
      
      emit(TodoLoaded(tasks: updatedTasks));
    }
  }

  Future<void> _onDeleteTask(DeleteTask event, Emitter<TodoState> emit) async {
    if (state is TodoLoaded) {
      final currentState = state as TodoLoaded;

      final updatedTasks = currentState.tasks.where((task) => task.id != event.id).toList();
      
      emit(TodoLoaded(tasks: updatedTasks));
    }
  }

  

}
