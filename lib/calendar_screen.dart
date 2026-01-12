import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'task_model.dart';
import 'task_editor.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  DateTime today = DateTime.now();
  DateTime shownMonth = DateTime.now();
  DateTime selectedDay = DateTime.now();
  Map<DateTime, List<Task>> tasksByDate = {};

  @override
  void initState() {
    super.initState();
    shownMonth = DateTime(today.year, today.month, 1);
    selectedDay = DateTime(today.year, today.month, today.day);
    _loadTasks();
  }

  Future<void> _loadTasks() async {
    final prefs = await SharedPreferences.getInstance();
    final String? tasksString = prefs.getString('saved_tasks');
    if (tasksString != null) {
      List<Task> allTasks = Task.decode(tasksString);
      Map<DateTime, List<Task>> tempMap = {};
      for (var task in allTasks) {
        DateTime dateKey = DateTime(
          task.date.year,
          task.date.month,
          task.date.day,
        );
        tempMap.putIfAbsent(dateKey, () => []).add(task);
      }
      setState(() {
        tasksByDate = tempMap;
      });
    }
  }

  Future<void> _saveTasks() async {
    final prefs = await SharedPreferences.getInstance();
    List<Task> allTasks = tasksByDate.values.expand((x) => x).toList();
    await prefs.setString('saved_tasks', Task.encode(allTasks));
  }

  void _changeMonth(int delta) {
    setState(() {
      shownMonth = DateTime(shownMonth.year, shownMonth.month + delta, 1);
    });
  }

  void _changeYear(int delta) {
    setState(() {
      shownMonth = DateTime(shownMonth.year + delta, shownMonth.month, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final dateKey = DateTime(
      selectedDay.year,
      selectedDay.month,
      selectedDay.day,
    );
    final dayTasks = tasksByDate[dateKey] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF0D1F12),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text("CALENDAR"),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today, color: Color(0xFF69F0AE)),
            onPressed: () {
              setState(() {
                shownMonth = DateTime(today.year, today.month, 1);
                selectedDay = DateTime(today.year, today.month, today.day);
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildHeader(),
          _buildGrid(),
          const Divider(color: Color(0xFF2E7D32), indent: 20, endIndent: 20),
          Expanded(child: _buildTaskList(dayTasks, dateKey)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF69F0AE),
        onPressed: () {
          _addNewTask();
        },
        child: const Icon(Icons.add, color: Colors.black),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.keyboard_double_arrow_left,
                      size: 20,
                    ),
                    onPressed: () {
                      _changeYear(-1);
                    },
                    tooltip: "Предыдущий год",
                  ),
                  Text(
                    DateFormat('yyyy').format(shownMonth),
                    style: const TextStyle(
                      color: Color(0xFF69F0AE),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.keyboard_double_arrow_right,
                      size: 20,
                    ),
                    onPressed: () {
                      _changeYear(1);
                    },
                    tooltip: "Следующий год",
                  ),
                ],
              ),
              Row(
                children: [
                  Text(
                    DateFormat(
                      'MMMM',
                      'ru_RU',
                    ).format(shownMonth).toUpperCase(),
                    style: const TextStyle(
                      color: Color(0xFF4CAF50),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_left),
                    onPressed: () {
                      _changeMonth(-1);
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.arrow_right),
                    onPressed: () {
                      _changeMonth(1);
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    final firstDay = DateTime(shownMonth.year, shownMonth.month, 1);
    final lastDay = DateTime(shownMonth.year, shownMonth.month + 1, 0);
    final offset = firstDay.weekday - 1;
    final daysCount = lastDay.day;

    return GridView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
      ),
      itemCount: daysCount + offset,
      itemBuilder: (context, index) {
        if (index < offset) return const SizedBox();
        final dayNum = index - offset + 1;
        final currentDay = DateTime(shownMonth.year, shownMonth.month, dayNum);
        final isSelected = DateUtils.isSameDay(currentDay, selectedDay);

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedDay = currentDay;
            });
          },
          child: Container(
            margin: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF69F0AE)
                  : const Color(0xFF142B19),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: DateUtils.isSameDay(currentDay, today)
                    ? const Color(0xFF4CAF50)
                    : Colors.transparent,
              ),
            ),
            child: Center(
              child: Text(
                "$dayNum",
                style: TextStyle(
                  color: isSelected ? Colors.black : Colors.white,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildTaskList(List<Task> tasks, DateTime dateKey) {
    if (tasks.isEmpty) {
      return const Center(
        child: Text("ЗАДАЧ НЕТ", style: TextStyle(color: Colors.grey)),
      );
    }
    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final t = tasks[index];
        return ListTile(
          title: Text(
            t.title,
            style: TextStyle(
              color: t.done ? Colors.grey : Colors.white,
              decoration: t.done ? TextDecoration.lineThrough : null,
            ),
          ),
          leading: Checkbox(
            activeColor: const Color(0xFF69F0AE),
            value: t.done,
            onChanged: (v) {
              setState(() {
                tasks[index].done = v!;
                _saveTasks();
              });
            },
          ),
          onTap: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => TaskEditor(task: t)),
            );
            if (result is Task) {
              setState(() {
                tasks[index] = result;
              });
              _saveTasks();
            } else if (result == false) {
              setState(() {
                tasksByDate[dateKey]!.removeAt(index);
              });
              _saveTasks();
            }
          },
        );
      },
    );
  }

  void _addNewTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskEditor(initialDate: selectedDay),
      ),
    );
    if (result is Task) {
      final key = DateTime(
        result.date.year,
        result.date.month,
        result.date.day,
      );
      setState(() {
        tasksByDate.putIfAbsent(key, () => []).add(result);
      });
      _saveTasks();
    }
  }
}
