import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/home_view_model.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';
import '../../../routing/routes.dart';
import '../../../domain/models/goal/goal.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HomeViewModel>().startListeningToUserGoals();
    });
  }

  @override
  Widget build(BuildContext context) {

    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: CustomAppBar(title: viewModel.title),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        shape: const CircleBorder(),
        elevation: 3,
        onPressed: () => context.pushNamed(AppRoutes.add_goal),
        child: const Icon(Icons.add, color: Colors.blue, size: 30),
      ),
      body: Builder(
        builder: (context) {

          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }


          if (viewModel.goals.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.flag_outlined, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    "Поки що цілей немає.\nДодайте першу!",
                    textAlign: TextAlign.center,
                  //  style: GoogleFonts.pangolin(fontSize: 18, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          // 3. Список цілей
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: viewModel.goals.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final goal = viewModel.goals[index];
              return _GoalItem(
                goal: goal,
                viewModel: viewModel,
              );
            },
          );
        },
      ),
    );
  }
}


class _GoalItem extends StatelessWidget {
  final Goal goal;
  final HomeViewModel viewModel;

  const _GoalItem({
    required this.goal,
    required this.viewModel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ExpansionTile(
        key: PageStorageKey(goal.id),
        shape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),

        // Заголовок цілі
        title: Text(
          goal.title,
          style: GoogleFonts.pangolin(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            decoration: goal.isCompleted ? TextDecoration.lineThrough : null,
          //  color: goal.isCompleted ? Colors.grey : Colors.black87,
          ),
        ),


        subtitle: goal.subGoals.isNotEmpty
            ? Text(
          "${goal.subGoals.where((sg) => sg.isCompleted).length}/${goal.subGoals.length} done",
        //  style: const TextStyle(fontSize: 12, color: Colors.grey),
        )
            : null,

        children: [

          if (goal.description.isNotEmpty)
            InkWell(
              onTap: () {

                context.goNamed(
                    AppRoutes.goal_details,
                    pathParameters: {'goalId': goal.id}
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                color: Colors.transparent,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Divider(),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            goal.description,
                            style: GoogleFonts.roboto(
                              fontSize: 14,
                              fontStyle: FontStyle.italic,

                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Tooltip(
                          message: "Open Details",
                          child: Icon(Icons.open_in_new, size: 18, color: Colors.blueAccent),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),


          if (goal.subGoals.isNotEmpty) ...[
            const Divider(height: 1),
            ...goal.subGoals.map((subGoal) {
              return CheckboxListTile(
                dense: true,
                contentPadding: const EdgeInsets.only(left: 16, right: 8),
                title: Text(
                  subGoal.title,
                  style: TextStyle(
                    fontSize: 14,
                    decoration: subGoal.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,

                  ),
                ),
                value: subGoal.isCompleted,
                activeColor: Colors.green,
                onChanged: (bool? newValue) {
                  viewModel.toggleSubGoal(goal.id, subGoal.id);
                },
                controlAffinity: ListTileControlAffinity.leading,
              );
            }),
            const SizedBox(height: 8),
          ]
        ],
      ),
    );
  }
}