import 'sub_goal.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Goal {
  final String id;
  final String title;
  final String description;
  final DateTime deadline;
  final bool isCompleted;
  final List<SubGoal> subGoals;
  final String? userId;

  Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.deadline,
    required this.isCompleted,
    required this.subGoals,
    this.userId,
  });

  // З Firestore
  factory Goal.fromMap(Map<String, dynamic> map, String documentId) {
    return Goal(
      id: documentId,
      userId: map['user_id'],
      title: map['title'] ?? '',
      description: map['description'] ?? '',
      deadline: (map['deadline'] as Timestamp).toDate(),
      isCompleted: map['isCompleted'] ?? false,
      subGoals: (map['subGoals'] as List<dynamic>?)
          ?.map((e) => SubGoal.fromMap(e as Map<String, dynamic>))
          .toList() ??
          [],
    );
  }

  // У Firestore
  Map<String, dynamic> toMap() {
    return {
      'user_id': userId,
      'title': title,
      'description': description,
      'deadline': Timestamp.fromDate(deadline),
      'isCompleted': isCompleted,
      'subGoals': subGoals.map((sg) => sg.toMap()).toList(),
    };
  }
}