import 'package:flutter/material.dart';
import 'task_model.dart';
import 'main.dart';

class TaskEditorScreen extends StatefulWidget {
  final Task? task;
  const TaskEditorScreen({super.key, this.task});

  @override
  State<TaskEditorScreen> createState() => _TaskEditorScreenState();
}

class _TaskEditorScreenState extends State<TaskEditorScreen> {
  late TextEditingController _titleCtrl;
  late TextEditingController _descCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.task?.title ?? "");
    _descCtrl = TextEditingController(text: widget.task?.description ?? "");
  }

  void _confirmDelete() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cardBg,
        title: const Text("УДАЛИТЬ?", style: TextStyle(color: AppColors.error)),
        content: const Text("Это действие нельзя отменить."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("ОТМЕНА"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context, false);
            },
            child: const Text(
              "УДАЛИТЬ",
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  void _handleSave() {
    if (_titleCtrl.text.trim().isEmpty) return;

    Navigator.pop(
      context,
      Task(
        title: _titleCtrl.text,
        description: _descCtrl.text,
        isDone: widget.task?.isDone ?? false,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.task != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(isEdit ? "EDIT_TASK" : "NEW_TASK"),
        actions: [
          if (isEdit)
            IconButton(
              icon: const Icon(Icons.delete_outline),
              onPressed: _confirmDelete,
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildField(_titleCtrl, "НАЗВАНИЕ", 1),
            const SizedBox(height: 20),
            _buildField(_descCtrl, "ОПИСАНИЕ", 5),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accent,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _handleSave,
                child: Text(
                  isEdit ? "СОХРАНИТЬ" : "СОЗДАТЬ",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController ctrl, String label, int lines) {
    return TextField(
      controller: ctrl,
      maxLines: lines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppColors.secondaryText),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.secondaryText.withOpacity(0.2),
          ),
        ),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.accent),
        ),
        filled: true,
        fillColor: AppColors.cardBg,
      ),
    );
  }
}
