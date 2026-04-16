import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task.dart';

class RemoteTasksRepository {
  final String baseUrl = "https://build-wild-moon-3520.fly.dev/tasks";

  // GET all tasks
  Future<List<Task>> getTasks() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Task.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load tasks");
    }
  }

  // CREATE task
  Future<void> createTask(Task task) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(task.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to create task");
    }
  }

  // DELETE task
  Future<void> deleteTask(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/$id"));

    if (response.statusCode != 204) {
      throw Exception("Failed to delete task");
    }
  }
}
