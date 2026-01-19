class Task {
  String id;
  String title;
  String note;
  String date;
  String startTime;
  int colorIndex; // 0: Blue, 1: Pink, 2: Orange
  bool isCompleted;

  Task({
    required this.id,
    required this.title,
    required this.note,
    required this.date,
    required this.startTime,
    required this.colorIndex,
    this.isCompleted = false,
  });
}
