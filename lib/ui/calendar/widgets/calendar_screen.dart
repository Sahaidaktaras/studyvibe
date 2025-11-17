import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:table_calendar/table_calendar.dart';
import '../view_models/calendar_view_model.dart';
import '../../custom_app_bar/widgets/custom_app_bar.dart';


class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<CalendarViewModel>();

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(title: viewModel.title),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          SizedBox(
            width: 120,
            child: _buildLeftControls(context, viewModel),
          ),

          Expanded(
            child: _buildCalendar(context, viewModel),
          ),
        ],
      ),
    );
  }


  Widget _buildLeftControls(BuildContext context, CalendarViewModel viewModel) {
    final List<int> years = [2024, 2025, 2026];
    final List<int> months = List.generate(12, (index) => index + 1);

    return Container(
      padding: const EdgeInsets.all(8.0),

      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Theme.of(context).dividerColor),
        ),
      ),
      child: Column(
        children: [
          _buildDropdown(
            context: context,
            value: viewModel.selectedYear,
            items: years.map((year) => DropdownMenuItem(
              value: year,
              child: Text(year.toString())
            )).toList(),
            onChanged: (val) => viewModel.onYearChanged(val as int?),
          ),
          const SizedBox(height: 10),

          _buildDropdown(
            context: context,
            value: viewModel.selectedMonth,
            items: months.map((month) => DropdownMenuItem(
              value: month,

              child: Text(month.toString().padLeft(2, '0')),
            )).toList(),
            onChanged: (val) => viewModel.onMonthChanged(val as int?),
          ),
          const SizedBox(height: 10),

          _buildDropdown(
            context: context,
            value: viewModel.selectedView,
            items: ["class schedule", "exams", "deadlines"]
                .map((view) => DropdownMenuItem(
                      value: view,
                      child: Text(
                        view,
                        style: const TextStyle(fontSize: 12), // Менший шрифт для довгих слів
                        overflow: TextOverflow.ellipsis,
                      ),
                    ))
                .toList(),
            onChanged: (val) => viewModel.onViewChanged(val as String?),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown({
    required BuildContext context,
    required dynamic value,
    required List<DropdownMenuItem> items,
    required ValueChanged<dynamic> onChanged,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.3),
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: theme.dividerColor),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton(
          value: value,
          items: items,
          onChanged: onChanged,
          isExpanded: true,
          icon: Icon(Icons.arrow_drop_down, color: theme.iconTheme.color),
          style: theme.textTheme.bodyMedium,
          dropdownColor: theme.cardColor,
      ),
    ));
  }


  Widget _buildCalendar(BuildContext context, CalendarViewModel viewModel) {
    return TableCalendar<CalendarEvent>(

      firstDay: DateTime.utc(2010, 1, 1),
      lastDay: DateTime.utc(2040, 12, 31),
      focusedDay: viewModel.focusedDay,
      locale: 'uk_UA',


      startingDayOfWeek: StartingDayOfWeek.monday,


      shouldFillViewport: true,


      selectedDayPredicate: (day) => isSameDay(viewModel.selectedDay, day),
      calendarFormat: viewModel.calendarFormat,
      eventLoader: viewModel.getEventsForDay,
      onDaySelected: viewModel.onDaySelected,
      onPageChanged: viewModel.onPageChanged,

      headerVisible: false,

      daysOfWeekStyle: DaysOfWeekStyle(
        weekendStyle: TextStyle(
          color: Theme.of(context).colorScheme.error,
          fontWeight: FontWeight.bold
        ),
        weekdayStyle: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          fontWeight: FontWeight.bold
        ),
      ),

      calendarBuilders: CalendarBuilders(

        defaultBuilder: (context, day, focusedDay) {
          return _buildDayCell(context, day: day);
        },

        selectedBuilder: (context, day, focusedDay) {
          return _buildDayCell(
            context,
            day: day,
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            isHighlight: true,
          );
        },

        todayBuilder: (context, day, focusedDay) {
          return _buildDayCell(
            context,
            day: day,
            backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
          );
        },

        outsideBuilder: (context, day, focusedDay) {
          return _buildDayCell(
            context,
            day: day,
            isOutside: true,
          );
        },

        markerBuilder: (context, day, events) {
          if (events.isEmpty) return null;
          return Positioned(
            right: 4,
            bottom: 4,
            child: Text(
              events.first.title.split(' ')[0],
              style: TextStyle(

                color: Theme.of(context).colorScheme.primary,
                fontSize: 10,
                fontWeight: FontWeight.bold
              ),
            ),
          );
        },
      ),
    );
  }


  Widget _buildDayCell(
    BuildContext context, {
    required DateTime day,
    Color? backgroundColor,
    bool isOutside = false,
    bool isHighlight = false,
  }) {
    final theme = Theme.of(context);



    final isSunday = day.weekday == DateTime.sunday;


    Color textColor;
    if (isOutside) {
      textColor = theme.colorScheme.onSurface.withOpacity(0.3);
    } else if (isHighlight) {
      textColor = theme.colorScheme.onPrimaryContainer;
    } else {
      textColor = theme.colorScheme.onSurface;
    }

    Color borderColor = theme.colorScheme.outlineVariant;

    if (isSunday && !isOutside) {
       borderColor = theme.colorScheme.primary.withOpacity(0.5);
    }

    return Container(

      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(
          color: borderColor,
          width: 1
        ),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            '${day.day}',
            style: TextStyle(
              color: textColor,
              fontWeight: isHighlight ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }
}