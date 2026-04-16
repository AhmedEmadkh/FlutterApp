// import 'package:sqflite/sqflite.dart';
// import 'package:path/path.dart';
// import '../models/task.dart';

// class TasksRepository {
//   static Database? _database;

//   Future<Database> get database async {
//     if (_database != null) return _database!;
//     _database = await initDB();
//     return _database!;
//   }

//   Future<Database> initDB() async {
//     final path = join(await getDatabasesPath(), 'tasks.db');

//     return await openDatabase(
//       path,
//       version: 1,
//       onCreate: (db, version) async {
//         await db.execute('''
//         CREATE TABLE tasks(
//           id INTEGER PRIMARY KEY,
//           title TEXT,
//           Desc TEXT,
//           Category TEXT,
//           isDone INTEGER
//         )
//         ''');
//       },
//     );
//   }

//   Future<void> insertTask(Task task) async {
//     final db = await database;
//     await db.insert(
//       'tasks',
//       task.toMap(),
//       conflictAlgorithm: ConflictAlgorithm.replace,
//     );
//   }

//   Future<List<Task>> getTasks() async {
//     final db = await database;
//     final List<Map<String, dynamic>> maps = await db.query('tasks');

//     return maps.map((e) => Task.fromMap(e)).toList();
//   }

//   Future<void> deleteTask(int id) async {
//     final db = await database;
//     await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
//   }
// }
