import 'dart:convert';

class Task {
  final String title;
  final String description;
  bool done;
  final DateTime date;

  Task({
    required this.title,
    required this.description,
    this.done = false,
    required this.date,
  });

  Task copyWith({
    String? title,
    String? description,
    bool? done,
    DateTime? date,
  }) {
    return Task(
      title: title ?? this.title,
      description: description ?? this.description,
      done: done ?? this.done,
      date: date ?? this.date,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'done': done,
      'date': date.toIso8601String(),
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      done: map['done'] ?? false,
      date: DateTime.parse(map['date']),
    );
  }

  static String encode(List<Task> tasks) => json.encode(
    tasks.map<Map<String, dynamic>>((task) => task.toMap()).toList(),
  );

  static List<Task> decode(String str) => (json.decode(str) as List<dynamic>)
      .map<Task>((item) => Task.fromMap(item))
      .toList();
}
