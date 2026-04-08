import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class TaskService {
  final CollectionReference _taskCollection = FirebaseFirestore.instance
      .collection('tasks');

  Stream<List<Task>> streamTasks() {
    return _taskCollection.orderBy('createdAt').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Task.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  Future<void> addTask(String title) async {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;

    await _taskCollection.add({
      'title': trimmed,
      'isCompleted': false,
      'subtasks': <Map<String, dynamic>>[],
      'createdAt': DateTime.now().toIso8601String(),
    });
  }

  Future<void> updateTask(Task task) async {
    await _taskCollection.doc(task.id).update(task.toMap());
  }

  Future<void> toggleTaskCompletion(Task task) async {
    await _taskCollection.doc(task.id).update({
      'isCompleted': !task.isCompleted,
    });
  }

  Future<void> deleteTask(String taskId) async {
    await _taskCollection.doc(taskId).delete();
  }

  Future<void> addSubtask(Task task, String subtaskTitle) async {
    final trimmed = subtaskTitle.trim();
    if (trimmed.isEmpty) return;

    final updatedSubtasks = List<Map<String, dynamic>>.from(task.subtasks);
    updatedSubtasks.add({'title': trimmed, 'isCompleted': false});

    await _taskCollection.doc(task.id).update({'subtasks': updatedSubtasks});
  }

  Future<void> toggleSubtask(Task task, int index) async {
    final updatedSubtasks = List<Map<String, dynamic>>.from(task.subtasks);

    updatedSubtasks[index] = {
      ...updatedSubtasks[index],
      'isCompleted': !(updatedSubtasks[index]['isCompleted'] ?? false),
    };

    await _taskCollection.doc(task.id).update({'subtasks': updatedSubtasks});
  }

  Future<void> deleteSubtask(Task task, int index) async {
    final updatedSubtasks = List<Map<String, dynamic>>.from(task.subtasks);
    updatedSubtasks.removeAt(index);

    await _taskCollection.doc(task.id).update({'subtasks': updatedSubtasks});
  }
}
