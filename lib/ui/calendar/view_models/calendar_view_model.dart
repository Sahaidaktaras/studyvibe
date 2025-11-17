import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

// Проста модель для події. У вас це може бути 'ClassSchedule'
class CalendarEvent {
  final String title;
  CalendarEvent(this.title);
}

class CalendarViewModel with ChangeNotifier {
  // --- Стан для table_calendar ---
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay = DateTime.now();
  CalendarFormat _calendarFormat = CalendarFormat.month;
  String get title => 'CALENDAR';
  // --- Стан для ваших Dropdowns ---
  // (Використовуємо дані з _focusedDay для синхронізації)
  int get selectedYear => _focusedDay.year;
  int get selectedMonth => _focusedDay.month;
  // TODO: Додайте свою логіку для "class schedule"
  String _selectedView = "class schedule";

  // --- Стан для подій (приклад) ---
  // Використовуємо Map, де ключ - це DateTime (тільки день),
  // а значення - список подій на цей день.
  final Map<DateTime, List<CalendarEvent>> _events = {
    // Додамо фейкову подію на сьогодні + 2 дні
    DateTime.utc(DateTime.now().year, DateTime.now().month, DateTime.now().day + 2): [
      CalendarEvent('08:00 - Лекція з Flutter'),
      CalendarEvent('10:00 - Практика'),
    ],
    // "O8..." з вашого дизайну (на 1-ше число)
    DateTime.utc(DateTime.now().year, DateTime.now().month, 1): [
      CalendarEvent('08:00 - Ранкова пара'),
    ],
  };

  // --- Геттери для UI ---
  DateTime get focusedDay => _focusedDay;
  DateTime? get selectedDay => _selectedDay;
  CalendarFormat get calendarFormat => _calendarFormat;
  String get selectedView => _selectedView;

  // --- Методи для завантаження подій ---
  // Цей метод викликається table_calendar для кожного дня
  List<CalendarEvent> getEventsForDay(DateTime day) {
    // Важливо: нормалізувати 'day', щоб ігнорувати час
    final normalizedDay = DateTime.utc(day.year, day.month, day.day);
    return _events[normalizedDay] ?? [];
  }

  // --- Обробники подій з UI ---

  // Викликається, коли користувач обирає рік
  void onYearChanged(int? year) {
    if (year == null) return;
    _focusedDay = DateTime(year, _focusedDay.month, _focusedDay.day);
    notifyListeners();
  }

  // Викликається, коли користувач обирає місяць (1 = Січень, 12 = Грудень)
  void onMonthChanged(int? month) {
    if (month == null) return;
    _focusedDay = DateTime(_focusedDay.year, month, _focusedDay.day);
    notifyListeners();
  }

  // Викликається, коли користувач обирає тип розкладу
  void onViewChanged(String? view) {
    if (view == null) return;
    _selectedView = view;
    notifyListeners();
    // (Тут може бути логіка фільтрації подій)
  }

  // Викликається, коли користувач натискає на день у календарі
  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay; // оновлюємо фокус
      notifyListeners();
    }
  }

  // Викликається, коли користувач гортає календар
  void onPageChanged(DateTime focusedDay) {
    _focusedDay = focusedDay;
    // Оновлюємо і _selectedDay, щоб "скинути" вибір при зміні місяця
    _selectedDay = null;
    notifyListeners();
  }
}