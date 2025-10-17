import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../view_models/calendar_view_model.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({super.key, required this.viewModel});
  final CalendarViewModel viewModel;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {

  @override
  Widget build(BuildContext context) {
    return Consumer<CalendarViewModel>(
      builder: (context, viewModel, child) {
        final isWide = MediaQuery.of(context).size.width > 800;
        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  alignment: Alignment.centerLeft,
                  child: RichText(
                    text: TextSpan(
                      text: 'StudyVibe',
                      style: GoogleFonts.schoolbell(
                        fontSize: 27,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                Container(
                  alignment: Alignment.centerRight,
                  child: RichText(
                    textAlign: TextAlign.right,
                    overflow: TextOverflow.ellipsis,
                    text: TextSpan(
                      text: viewModel.title,
                      style: GoogleFonts.pangolin(
                        fontSize: 24,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: isWide
                    ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: _buildTaskList(theme)),
                    const SizedBox(width: 20),
                    Expanded(child: _buildCalendarSection()),
                  ],
                )
                    : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTaskList(theme),
                    const SizedBox(height: 20),
                    _buildCalendarSection(),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  /// TASK LIST
  Widget _buildTaskList(ThemeData theme) {
    final tasks = [
      {'color': Colors.red, 'title': 'Databases'},
      {'color': Colors.blue, 'title': 'Cross Programming'},
      {'color': Colors.orange, 'title': 'Mobile Development'},
      {'color': Colors.green, 'title': 'English'},
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.brightness == Brightness.light
                ? Colors.grey.withOpacity(0.2)
                : Colors.black26,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tasks',
            style: GoogleFonts.pangolin(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: theme.textTheme.bodyLarge!.color,
            ),
          ),
          const SizedBox(height: 12),
          ...tasks.map(
                (task) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: task['color'] as Color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    task['title'] as String,
                    style: GoogleFonts.pangolin(
                      fontSize: 18,
                      color: theme.textTheme.bodyLarge!.color,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildButton('DEL TASK'),
              _buildButton('ADD TASK'),
            ],
          ),
        ],
      ),
    );
  }

  /// CALENDAR SECTION
  Widget _buildCalendarSection() {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: theme.brightness == Brightness.light
                ? Colors.grey.withOpacity(0.2)
                : Colors.black26,
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],

      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// DROPDOWNS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildDropdown('2025'),
              _buildDropdown('October'),
              _buildDropdown('All Tasks'),
            ],
          ),
          const SizedBox(height: 20),

          /// GRID
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildDropdown(String label) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: GoogleFonts.pangolin(
              fontSize: 16,
            ),
          ),
          const Icon(Icons.arrow_drop_down),
        ],
      ),
    );
  }

  /// FIXED 7x5 GRID CALENDAR
  Widget _buildCalendarGrid() {
    final theme = Theme.of(context);
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final pad = 2; // Padding for October 2025 (starts on Wednesday)
    final daysInMonth = 31;
    final eventDays = {
      5: Colors.redAccent,
      12: Colors.blueAccent,
      18: Colors.orangeAccent,
      22: Colors.greenAccent,
      30: Colors.purpleAccent,
    };

    return Column(
      children: [
        /// Days header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: days
              .map(
                (d) => Expanded(
              child: Center(
                child: Text(
                  d,
                  style: GoogleFonts.pangolin(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          )
              .toList(),
        ),
        const SizedBox(height: 10),

        /// 7x5 grid (responsive)
        GridView.builder(
          itemCount: 35,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            final day = index - pad + 1;
            if (index < pad || day > daysInMonth) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: theme.dividerColor),
                ),
              );
            }
            final color = eventDays[day];
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    '$day',
                    style: GoogleFonts.pangolin(
                      fontSize: 16,
                    ),
                  ),
                  if (color != null)
                    Positioned(
                      bottom: 6,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildButton(String label) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        label,
        style: GoogleFonts.pangolin(fontSize: 16),
      ),
    );
  }
}