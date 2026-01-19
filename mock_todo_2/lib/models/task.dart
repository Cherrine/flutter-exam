class Task {
  String id;
  String title;
  String note;
  bool isDone;
  String category; // 'Work', 'Personal', 'Urgent'
  DateTime date;

  Task({
    required this.id,
    required this.title,
    required this.note,
    this.isDone = false,
    required this.category,
    required this.date,
  });

  // Convert to Map for saving (JSON)
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'note': note,
      'isDone': isDone,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  // Create from Map for loading
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      note: map['note'],
      isDone: map['isDone'],
      category: map['category'],
      date: DateTime.parse(map['date']),
    );
  }
}