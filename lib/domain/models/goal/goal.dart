import 'sub_goal.dart';

class Goal{
  Goal({
    required this.id,
    required this.title,
    required this.description,
    required this.subGoals
});

  final String id;
  final String title;
  final String description;
  final List<SubGoal> subGoals;

}