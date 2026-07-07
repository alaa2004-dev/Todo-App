import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart'; // 👈 استيراد مكتبة الفايربيس للمزامنة أونلاين
import 'dart:io'; // لفحص حالة الاتصال بالإنترنت
import '../models/task_model.dart';
import '../services/database_helper.dart';

class TaskProvider with ChangeNotifier {
  List<TaskModel> _tasks = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<TaskModel> get tasks => _tasks;

  Future<void> loadTasks() async {
    _tasks = await DatabaseHelper.instance.getAllTasks();
    notifyListeners();

    await syncTasksWithFirebase();
  }

  Future<void> syncTasksWithFirebase() async {
    try {
      final result = await InternetAddress.lookup('google.com');
      if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {

        List<TaskModel> unSyncedTasks = _tasks.where((task) => task.isSynced == 0).toList();

        for (var task in unSyncedTasks) {
          await _firestore.collection('tasks').doc(task.id).set({
            'id': task.id,
            'title': task.title,
            'description': task.description,
            'isCompleted': task.isCompleted,
          });

          task.isSynced = 1;
          await DatabaseHelper.instance.updateTask(task);
        }

        _tasks = await DatabaseHelper.instance.getAllTasks();
        notifyListeners();
        print(" Data Synchronization Successful!");
      }
    } catch (_) {
      print(" Device Offline. Sync will retry later.");
    }
  }


  Future<void> addTask(String title, String description) async {
    final newTask = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      isCompleted: false,
      isSynced: 0,
    );

    await DatabaseHelper.instance.insertTask(newTask);
    await loadTasks();
  }


  Future<void> updateTaskDetails(String id, String newTitle, String newDescription) async {
    int index = _tasks.indexWhere((t) => t.id == id);
    if (index != -1) {
      _tasks[index].title = newTitle;
      _tasks[index].description = newDescription;
      _tasks[index].isSynced = 0;

      await DatabaseHelper.instance.updateTask(_tasks[index]);
      await loadTasks();
    }
  }

  Future<void> toggleTaskStatus(TaskModel task) async {
    task.isCompleted = !task.isCompleted;
    task.isSynced = 0;
    await DatabaseHelper.instance.updateTask(task);
    await loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await DatabaseHelper.instance.deleteTask(id);

    try {
      await _firestore.collection('tasks').doc(id).delete();
    } catch (_) {}

    await loadTasks();
  }
}