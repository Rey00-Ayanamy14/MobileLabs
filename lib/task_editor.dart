import 'package:flutter/material.dart';
import 'task_model.dart';

class TaskEditor extends StatefulWidget {
  final Task? task;
  final DateTime? initialDate;

  const TaskEditor({super.key, this.task, this.initialDate});

  @override
  State<TaskEditor> createState() => _TaskEditorState();
}

class _TaskEditorState extends State<TaskEditor> {
  late TextEditingController titleCtrl;
  late TextEditingController descCtrl;

  @override
  void initState() {
    super.initState();
    titleCtrl = TextEditingController(text: widget.task?.title ?? "");
    descCtrl = TextEditingController(text: widget.task?.description ?? "");
  }

  void _saveTask() {
    if (titleCtrl.text.isEmpty) return;
    final newTask = Task(
      title: titleCtrl.text,
      description: descCtrl.text,
      done: widget.task?.done ?? false,
      date: widget.task?.date ?? widget.initialDate ?? DateTime.now(),
    );
    Navigator.pop(context, newTask);
  }

  @override
  Widget build(BuildContext context) {
    bool editing = widget.task != null;
    return Scaffold(
      backgroundColor: const Color(0xFF0D1F12),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(editing ? "ИЗМЕНИТЬ" : "НОВАЯ ЗАДАЧА"),
        actions: [
          if (editing)
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.redAccent),
              onPressed: () {
                Navigator.pop(context, false);
              },
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleCtrl,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "НАЗВАНИЕ",
                labelStyle: TextStyle(color: Color(0xFF4CAF50)),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF2E7D32)),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descCtrl,
              style: const TextStyle(color: Colors.white),
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "ОПИСАНИЕ",
                labelStyle: TextStyle(color: Color(0xFF4CAF50)),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF2E7D32)),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF69F0AE),
                ),
                onPressed: () {
                  _saveTask();
                },
                child: const Text(
                  "СОХРАНИТЬ",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
