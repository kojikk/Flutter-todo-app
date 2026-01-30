import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final int id;
  final String title;
  final bool isCompleted;

  const Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  Task toggleCompleted() {
    return Task(
      id: id,
      title: title,
      isCompleted: !isCompleted,
    );
  }
    
  @override
  List<Object?> get props => [id, title, isCompleted];

  Map<String, dynamic> toJson() => {
  'id': id,
  'title': title,
  'isCompleted': isCompleted,
  };

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      isCompleted: json['isCompleted'],
    );
  }

}