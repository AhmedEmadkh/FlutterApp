import 'package:flutter/material.dart';
import 'package:lab_app/data/tasks_repository.dart';
import 'package:lab_app/models/task.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  String? selectedCategory = categories[0];
  TextEditingController titleController = TextEditingController();
  TextEditingController descController = TextEditingController();

  Future<void> saveTask() async {
    //title
    //desc
    //category
    if (titleController.text.isEmpty ||
        descController.text.isEmpty ||
        selectedCategory == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please fill all the fields")));
      return;
    }
    final repo = TasksRepository();
    final newTask = Task(
      id: DateTime.now().microsecondsSinceEpoch,
      title: titleController.text,
      Desc: descController.text,
      Category: selectedCategory,
    );
    await repo.insertTask(newTask);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Task"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Task Title',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descController,
              decoration: const InputDecoration(
                labelText: 'Task Description',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: selectedCategory,
              items: categories.map((categories) {
                return DropdownMenuItem(
                  value: categories,
                  child: Text(categories),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Category',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                saveTask();
              },
              child: Text("Add Task"),
            ),
          ],
        ),
      ),
    );
  }
}
