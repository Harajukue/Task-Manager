import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';

class TaskTile extends StatefulWidget {
  final Task task;
  final TaskService service;

  const TaskTile({super.key, required this.task, required this.service});

  @override
  State<TaskTile> createState() => _TaskTileState();
}

class _TaskTileState extends State<TaskTile> {
  final TextEditingController _subtaskController = TextEditingController();
  bool _expanded = false;

  void _addSubtask() {
    final text = _subtaskController.text.trim();
    if (text.isEmpty) return;
    final updated = widget.task.copyWith(
      subtasks: [...widget.task.subtasks, text],
    );
    widget.service.updateTask(updated);
    _subtaskController.clear();
  }

  void _removeSubtask(int index) {
    final newSubtasks = List<String>.from(widget.task.subtasks)..removeAt(index);
    widget.service.updateTask(widget.task.copyWith(subtasks: newSubtasks));
  }

  @override
  void dispose() {
    _subtaskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Column(
        children: [
          ListTile(
            leading: Checkbox(
              value: widget.task.isCompleted,
              onChanged: (_) {
                widget.service.updateTask(
                  widget.task.copyWith(isCompleted: !widget.task.isCompleted),
                );
              },
            ),
            title: Text(
              widget.task.name,
              style: TextStyle(
                decoration: widget.task.isCompleted
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
                  onPressed: () => setState(() => _expanded = !_expanded),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => widget.service.deleteTask(widget.task.id),
                ),
              ],
            ),
          ),
          if (_expanded) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ...widget.task.subtasks.asMap().entries.map((entry) {
                    return ListTile(
                      dense: true,
                      title: Text(entry.value),
                      trailing: IconButton(
                        icon: const Icon(Icons.remove_circle, color: Colors.red, size: 20),
                        onPressed: () => _removeSubtask(entry.key),
                      ),
                    );
                  }),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _subtaskController,
                          decoration: const InputDecoration(
                            hintText: 'Add subtask...',
                            isDense: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: _addSubtask,
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
