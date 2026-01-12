import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'task_model.dart';
import 'task_editor_screen.dart';
import 'main.dart';

class TodoHomeScreen extends StatefulWidget {
  const TodoHomeScreen({super.key});

  @override
  State<TodoHomeScreen> createState() => _TodoHomeScreenState();
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  List<Task> _tasks = [];
  String _filter = "all";

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString("tasks_storage");
    if (data != null) {
      setState(() {
        Iterable list = jsonDecode(data);
        _tasks = list.map((model) => Task.fromJson(model)).toList();
      });
    }
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("tasks_storage", jsonEncode(_tasks));
  }

  List<Task> _getFilteredList() {
    switch (_filter) {
      case "active":
        return _tasks.where((t) => !t.isDone).toList();
      case "done":
        return _tasks.where((t) => t.isDone).toList();
      default:
        return _tasks;
    }
  }

  void _openEditor({Task? task, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => TaskEditorScreen(task: task)),
    );

    if (result is Task) {
      setState(() {
        index == null ? _tasks.add(result) : _tasks[index] = result;
        _saveData();
      });
    } else if (result == false && index != null) {
      setState(() {
        _tasks.removeAt(index);
        _saveData();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayList = _getFilteredList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          "To Do",
          style: TextStyle(color: AppColors.secondaryText),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.filter_list, color: AppColors.accent),
            onSelected: (val) => setState(() => _filter = val),
            itemBuilder: (_) => [
              const PopupMenuItem(value: "all", child: Text("ВСЕ")),
              const PopupMenuItem(value: "active", child: Text("ТЕКУЩИЕ")),
              const PopupMenuItem(value: "done", child: Text("ГОТОВО")),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.accent,
        onPressed: () => _openEditor(),
        child: const Icon(Icons.add, color: Colors.black),
      ),
      body: _tasks.isEmpty ? const _EmptyState() : _buildList(displayList),
    );
  }

  Widget _buildList(List<Task> list) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: list.length,
      itemBuilder: (context, i) {
        final task = list[i];
        final realIndex = _tasks.indexOf(task);
        return TaskCard(
          task: task,
          onToggle: (val) => setState(() {
            task.isDone = val!;
            _saveData();
          }),
          onTap: () => _openEditor(task: task, index: realIndex),
        );
      },
    );
  }
}

class TaskCard extends StatelessWidget {
  final Task task;
  final Function(bool?) onToggle;
  final VoidCallback onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.secondaryText.withOpacity(0.2)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Checkbox(
          activeColor: AppColors.accent,
          checkColor: Colors.black,
          value: task.isDone,
          onChanged: onToggle,
        ),
        title: Text(
          task.title,
          style: TextStyle(
            color: task.isDone
                ? AppColors.secondaryText.withOpacity(0.5)
                : AppColors.primaryText,
            decoration: task.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          task.description,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: AppColors.secondaryText,
          size: 18,
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.terminal,
            size: 64,
            color: AppColors.secondaryText.withOpacity(0.3),
          ),
          const SizedBox(height: 16),
          const Text(
            "Список пуст...",
            style: TextStyle(color: AppColors.secondaryText),
          ),
        ],
      ),
    );
  }
}
