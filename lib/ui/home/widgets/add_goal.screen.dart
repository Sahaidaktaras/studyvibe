// add_goal_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';
import '../view_models/add_goal_view_model.dart';

class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _subGoalController; // 1. Новий контролер
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {

    super.initState();
    final viewModel = context.read<AddGoalViewModel>();
    if (viewModel.addGoalCommand.completed || viewModel.addGoalCommand.error) {
      viewModel.addGoalCommand.clearResult();

    }
    _titleController = TextEditingController();
    _descriptionController = TextEditingController();
    _subGoalController = TextEditingController(); // Ініціалізація
  }
void onViewModelListener(){}
  
  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _subGoalController.dispose(); // Знищення
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AddGoalViewModel>();

    return ListenableBuilder(
      listenable: viewModel.addGoalCommand,
      builder: (context, _) {

        if (viewModel.addGoalCommand.completed) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) context.pop();
           viewModel.addGoalCommand.clearResult();
          });
        }
        if (viewModel.addGoalCommand.error ) {
          final errorMessage = viewModel.addGoalCommand.errorObject?.toString() ?? 'Unknown error';

          WidgetsBinding.instance.addPostFrameCallback((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Error: $errorMessage'),
                backgroundColor: Colors.red,
              ),
            );

           viewModel.addGoalCommand.clearResult();
          });
        }

        return Scaffold(
          appBar: CustomAppBar(title: viewModel.title),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            // 2. Додаємо скрол, щоб список підцілей не викликав overflow
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Goal Title ---
                    TextFormField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Goal Title',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.flag),
                      ),
                      validator: (value) =>
                      (value == null || value.isEmpty) ? 'Please enter a title' : null,
                    ),
                    const SizedBox(height: 16),

                    // --- Description ---
                    TextFormField(
                      controller: _descriptionController,
                      decoration: const InputDecoration(
                        labelText: 'Description (optional)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.description),
                      ),
                      maxLines: 3,
                    ),
                    const SizedBox(height: 24),

                    // --- SUB-GOALS SECTION (Нова секція) ---
                    const Text(
                      "Sub-goals",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),

                    // Поле додавання підцілі
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _subGoalController,
                            decoration: const InputDecoration(
                              hintText: 'Add a step...',
                              border: OutlineInputBorder(),
                              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            ),
                            // Додавання по Enter
                            onSubmitted: (_) => _addSubGoal(viewModel),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton.filled(
                          onPressed: () => _addSubGoal(viewModel),
                          icon: const Icon(Icons.add),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Список доданих підцілей
                    if (viewModel.subGoals.isNotEmpty)
                      ListView.separated(
                        shrinkWrap: true, // Важливо всередині SingleChildScrollView
                        physics: const NeverScrollableScrollPhysics(), // Скролить батьківський віджет
                        itemCount: viewModel.subGoals.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 4),
                        itemBuilder: (context, index) {
                          final subGoal = viewModel.subGoals[index];
                          return Container(
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: ListTile(
                              dense: true,
                              leading: const Icon(Icons.check_circle_outline, size: 20),
                              title: Text(subGoal.title),
                              trailing: IconButton(
                                icon: const Icon(Icons.close, color: Colors.grey),
                                onPressed: () => viewModel.removeSubGoal(subGoal.id),
                              ),
                            ),
                          );
                        },
                      ),

                    const SizedBox(height: 24),

                    // --- Deadline ---
                    ListenableBuilder(
                      listenable: viewModel,
                      builder: (context, child) {
                        final date = viewModel.deadline;
                        final dateText = date != null
                            ? DateFormat('yyyy-MM-dd').format(date)
                            : 'Select Deadline';

                        return InkWell(
                          onTap: () async {
                            final pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime.now(),
                              lastDate: DateTime(2100),
                            );
                            if (pickedDate != null) {
                              viewModel.setDeadline(pickedDate);
                            }
                          },
                          child: InputDecorator(
                            decoration: const InputDecoration(
                              labelText: 'Deadline',
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.calendar_today),
                            ),
                            child: Text(dateText),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 32),

                    // --- Save Button ---
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: FilledButton(
                        onPressed: viewModel.addGoalCommand.running
                            ? null
                            : () {
                          if (_formKey.currentState!.validate()) {
                            viewModel.saveGoal(
                              _titleController.text,
                              _descriptionController.text,
                            );
                          }
                        },
                        child: viewModel.addGoalCommand.running
                            ? const CircularProgressIndicator(color: Colors.white)
                            : const Text('SAVE GOAL'),
                      ),
                    ),
                    // Додатковий відступ знизу для зручності
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // Допоміжний метод для UI
  void _addSubGoal(AddGoalViewModel viewModel) {
    if (_subGoalController.text.isNotEmpty) {
      viewModel.addSubGoal(_subGoalController.text);
      _subGoalController.clear(); // Очищуємо поле після додавання
    }
  }
}