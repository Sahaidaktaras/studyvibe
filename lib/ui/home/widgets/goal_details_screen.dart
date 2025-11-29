import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/home_view_model.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';

class GoalDetailsScreen extends StatelessWidget {
  final String goalId;

  const GoalDetailsScreen({super.key, required this.goalId});

  @override
  Widget build(BuildContext context) {

    final viewModel = context.watch<HomeViewModel>();

    final goal = viewModel.goals.where((g) => g.id == goalId).firstOrNull;

// Якщо ціль не знайдено (наприклад, видалена) — показуємо помилку або пустий екран
    if (goal == null) {
      return Scaffold(
        appBar: CustomAppBar(title: "Помилка"),
        body: Center(child: Text("Ціль не знайдена або була видалена")),
      );
    }

    return Scaffold(

      appBar: CustomAppBar(title:  viewModel.title),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                goal.title,
                style: GoogleFonts.pangolin(fontSize: 28, fontWeight: FontWeight.normal),
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  goal.description,
                  style: GoogleFonts.roboto(fontSize: 16, height: 1.5),
                ),
              ),
              const SizedBox(height: 24),


              Text(
                "Етапи виконання:",
                style: GoogleFonts.pangolin(fontSize: 22),
              ),
              const SizedBox(height: 8),

              ...goal.subGoals.map((subGoal) {
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: CheckboxListTile(
                    title: Text(
                      subGoal.title,
                      style: TextStyle(
                        decoration: subGoal.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,

                      ),
                    ),
                    value: subGoal.isCompleted,
                    onChanged: (bool? newValue) {
                      viewModel.toggleSubGoal(goal.id, subGoal.id);
                    },
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}