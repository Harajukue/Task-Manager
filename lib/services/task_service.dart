import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task.dart';

class TaskService {
  final CollectionReference _tasks =
      FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask(String name) async {
    await _tasks.add(Task(id: '', name: name).toMap());
  }

  Stream<List<Task>> streamTasks() {
    return _tasks.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Task.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  Future<void> updateTask(Task task) async {
    await _tasks.doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String id) async {
    await _tasks.doc(id).delete();
  }
}
