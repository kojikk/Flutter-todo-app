import 'package:equatable/equatable.dart';

abstract class TodoEvent extends Equatable {
  const TodoEvent();

  @override
  List<Object?> get props => [];
}

class LoadTasks extends TodoEvent {
  const LoadTasks();
}

class AddTask extends TodoEvent {
  final String title;

  const AddTask({required this.title});

  @override
  List<Object?> get props => [title];
}

class ToggleTask extends TodoEvent {
  final int id;

  const ToggleTask({required this.id});

  @override
  List<Object?> get props => [id];
}

class DeleteTask extends TodoEvent {
  final int id;

  const DeleteTask({required this.id});

  @override
  List<Object?> get props => [id];
}