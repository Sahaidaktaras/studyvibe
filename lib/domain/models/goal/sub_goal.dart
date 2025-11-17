class SubGoal {
  final String id;
  final String title;
  bool isCompleted;

  SubGoal({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });
}