import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/task.dart';

class TaskRepository {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final String _tasksKey = 'tasks';

  Future<List<Task>> loadTasks() async {
    final jsonString = await _storage.read(key: _tasksKey);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => Task.fromJson(json)).toList();
    }
    return [];
  }

  Future<void> saveTasks(List<Task> tasks) async {
    final jsonList = tasks.map((task) => task.toJson()).toList();
    final jsonString = json.encode(jsonList);
    await _storage.write(key: _tasksKey, value: jsonString);
  }
}