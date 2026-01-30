import 'package:equatable/equatable.dart';
import 'package:secure_todo_app/models/task.dart';

abstract class TodoState extends Equatable {
  const TodoState();

  @override
  List<Object?> get props => [];
}

class TodoInitial extends TodoState {
  const TodoInitial();
}

class TodoLoading extends TodoState {
  const TodoLoading();
}

class TodoLoaded extends TodoState {
  final List<Task> tasks;

  const TodoLoaded({required this.tasks});

  @override
  List<Object?> get props => [tasks];
}

class TodoError extends TodoState {
  final String message;

  const TodoError({required this.message});

  @override
  List<Object?> get props => [message];
}

