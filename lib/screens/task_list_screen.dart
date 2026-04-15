import 'package:flutter/material.dart';
import 'package:lab_app/data/tasks_repository.dart';
import 'package:lab_app/models/task.dart';
import 'package:lab_app/screens/add_task_screen.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final TasksRepository repo = TasksRepository();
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
              subtitle: Text(tasks[index].Desc!),
              leading: Text(tasks[index].Category!),
              trailing: IconButton(
                onPressed: () async {
                  await repo.deleteTask(tasks[index].id!);
                  loadTasks();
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
