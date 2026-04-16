class Task {
  int? id;
  String? title;
  String? description;
  String? category;
  bool isDone;
  Task({
    this.id,
    required this.title,
    required this.description,
    required this.category,
    this.isDone = false,
  });
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      isDone: json['is_done'] ?? false,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'category': category,
      'is_done': isDone,
    };
  }
}

List<String> categories = ['Work', 'Personal', 'Shopping', 'Study'];
