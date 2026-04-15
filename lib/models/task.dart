class Task {
  int? id;
  String? title;
  String? Desc;
  String? Category;
  bool isDone;
  Task({
    this.id,
    required this.title,
    required this.Desc,
    required this.Category,
    this.isDone = false,
  });
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'Desc': Desc,
      'Category': Category,
      'isDone': isDone ? 1 : 0,
    };
  }

  static Task fromMap(Map<String, dynamic> taskmap) {
    return Task(
      id: taskmap['id'],
      title: taskmap['title'],
      Desc: taskmap['Desc'],
      Category: taskmap['Category'],
      isDone: (taskmap['isDone'] as int) == 1,
    );
  }
}

List<String> categories = ['Work', 'Personal', 'Shopping', 'Study'];
List<Task> tasks = [
  Task(
    title: "Finish Flutter project",
    Desc: "Complete the task manager UI",
    Category: "Work",
  ),
  Task(
    title: "Buy groceries",
    Desc: "Milk, Eggs, Bread, Fruits",
    Category: "Shopping",
  ),
  Task(
    title: "Study Flutter",
    Desc: "Learn navigation and state management",
    Category: "Study",
  ),
  Task(
    title: "Call a friend",
    Desc: "Check how he is doing",
    Category: "Personal",
  ),
];
