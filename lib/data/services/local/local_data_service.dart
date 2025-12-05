import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../config/assets.dart';
import '../../../../domain/models/goal/goal.dart';
import '../../../../domain/models/goal/sub_goal.dart';
import '../../../domain/models/user/user.dart';
class LocalDataService {


  User getUser() {
    return const User(
      // For demo purposes we use a local asset
      picture: 'assets/user.jpg',
      about: 'dont give up',
      id: '',
      firstName: 'Sofie',
      lastName: 'Yurchenko',
      email: 'dsfgsdg@gmail.com',
    );
  }

Future<List<Goal>> getGoals() async {

  return List.generate(10, (index) {
    final goalId = 'goal_${index + 1}';
    return Goal(
      id: goalId,
      title: 'GOAL #${index + 1} - Sample Goal',
      description: 'Це детальний опис для цілі #${index + 1}. Тут може бути будь-яка додаткова інформація, нотатки або критерії успіху.',
      subGoals: List.generate(3, (subIndex) {
        final subGoalId = '${goalId}_sub_${subIndex + 1}';
        return SubGoal(
          id: subGoalId,
          title: 'Підціль ${subIndex + 1} для Головної цілі ${index + 1}',
          isCompleted: subIndex % 2 == 0,
        );

      }),
        deadline: DateTime.now(),
        isCompleted: false,
    );
  });
}}