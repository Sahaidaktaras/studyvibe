class SubGoal {
  final String id;
  final String title;
  bool isCompleted;

  SubGoal({
    required this.id,
    required this.title,
    this.isCompleted = false,
  });

  factory SubGoal.fromMap(Map<String, dynamic> map) {
    return SubGoal(
      id: map['id'] as String,
      title: map['title'] as String,
      isCompleted: map['isCompleted'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isCompleted': isCompleted,
    };
  }
}


