import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/home_view_model.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';
import '../../../routing/routes.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: CustomAppBar(title: viewModel.title),
      body: viewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : viewModel.goals.isEmpty
          ? const Center(child: Text("Поки що цілей немає. Додайте першу!"))
          : ListView.builder(
        itemCount: viewModel.goals.length,
        itemBuilder: (context, index) {
          final goal = viewModel.goals[index];

          return ExpansionTile(
            key: PageStorageKey(goal.id),
            title: Text(
              goal.title,
              style: GoogleFonts.pangolin(fontSize: 18),
            ),
            children: [
              InkWell(
                onTap: () {
                  context.go('/goal/${goal.id}');
                },
                child: Container(
                  width: double.infinity, // Щоб клікабельною була вся ширина
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          goal.description,
                          style: GoogleFonts.roboto(
                            fontSize: 14,
                            fontStyle: FontStyle.italic,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      // Додамо маленьку іконку, щоб підказати юзеру, що сюди можна клікнути
                      const SizedBox(width: 8),
                      const Icon(Icons.open_in_new, size: 16, color: Colors.grey),
                    ],
                  ),
                ),
              ),
              // -----------------

              ...goal.subGoals.map((subGoal) {
                return CheckboxListTile(
                  title: Text(
                    subGoal.title,
                    style: TextStyle(
                      decoration: subGoal.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: subGoal.isCompleted ? Colors.grey : Colors.black,
                    ),
                  ),
                  value: subGoal.isCompleted,
                  onChanged: (bool? newValue) {
                    viewModel.toggleSubGoalStatus(goal.id, subGoal.id);
                  },
                  controlAffinity: ListTileControlAffinity.leading,
                );
              }).toList(),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        shape: const CircleBorder(),
        elevation: 3,
        onPressed: () => context.go(AppRoutes.add_goal),
        child: const Icon(Icons.add, color: Colors.blue, size: 30),
      ),
    );
  }
}