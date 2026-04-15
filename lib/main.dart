import 'package:flutter/material.dart';
import 'package:lab_app/screens/task_list_screen.dart';

void main() {
  runApp(const LAB_APP());
}

class LAB_APP extends StatelessWidget {
  const LAB_APP({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Flutter Demo', home: TaskListScreen());
  }
}
