import 'package:flutter/material.dart';
import 'package:lab_app/data/remote_tasks_repository.dart';
import 'package:lab_app/models/task.dart';
import 'package:lab_app/screens/add_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final RemoteTasksRepository repo = RemoteTasksRepository();
  List<Task> tasks = [];
  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() async {
    final loadedTasks = await repo.getTasks();
    setState(() {
      tasks = loadedTasks;
    });
  }

  void showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Delete Task"),
          content: Text("Are you sure?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("Cancel"),
            ),
            TextButton(
              onPressed: () async {
                await repo.deleteTask(tasks[index].id!);
                loadTasks();
                Navigator.pop(context);
              },
              child: Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddTaskScreen()),
          );
          loadTasks();
        },
        child: Icon(Icons.add),
      ),
      appBar: AppBar(
        title: Text("Task List"),
        backgroundColor: Colors.indigoAccent,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (BuildContext context, int index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(tasks[index].title!),
              subtitle: Text(tasks[index].description!),
              leading: Text(tasks[index].category!),
              trailing: IconButton(
                onPressed: () {
                  showDeleteDialog(index);
                },
                icon: Icon(Icons.delete),
                color: Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}
