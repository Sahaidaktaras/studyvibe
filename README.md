# study_vibe

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

studyvibe/
├── lib/
│   ├── config/
│   │   ├── assets.dart              # Конфігурація активів (шляхи до SVG, зображень)
│   │   ├── dependencies.dart        # Налаштування залежностей (Provider, Firebase)
│   ├── core/
│   │   ├── localization/
│   │   │   ├── app_localization.dart  # Локалізація (AppLocalizationDelegate)
│   │   │   ├── translations/         # .arb файли для локалізації
│   │   ├── themes/
│   │   │   ├── theme.dart           # Світла/темна теми з google_fonts
│   │   ├── ui/
│   │       ├── scroll_behavior.dart  # Кастомна поведінка прокрутки
│   ├── data/
│   │   ├── repositories/
│   │   │   ├── goal_repository.dart # Абстракція для цілей
│   │   │   ├── material_repository.dart # Абстракція для матеріалів
│   │   │   ├── user_repository.dart # Абстракція для профілю
│   │   ├── services/
│   │       ├── api/
│   │       │   ├── firebase_goal_service.dart # Firebase для цілей
│   │       │   ├── firebase_material_service.dart # Firebase для матеріалів
│   │       │   ├── firebase_user_service.dart # Firebase для профілю
│   │       ├── local/
│   │           ├── local_goal_service.dart # Локальне зберігання цілей (shared_preferences)
│   │           ├── local_material_service.dart # Локальне зберігання матеріалів
│   ├── domain/
│   │   ├── models/
│   │   │   ├── goal.dart            # Модель цілі (freezed)
│   │   │   ├── material.dart        # Модель матеріалу
│   │   │   ├── user.dart            # Модель користувача
│   │   ├── use_cases/
│   │       ├── create_goal.dart     # Use case для створення цілі
│   │       ├── get_goals.dart       # Use case для отримання цілей
│   │       ├── get_materials.dart   # Use case для матеріалів
│   │       ├── get_user.dart        # Use case для профілю
│   ├── routing/
│   │   ├── router.dart              # Конфігурація GoRouter
│   │   ├── routes.dart              # Визначення маршрутів
│   ├── ui/
│   │   ├── screens/
│   │   │   ├── auth/
│   │   │   │   ├── view_models/auth_view_model.dart
│   │   │   │   ├── widgets/auth_screen.dart
│   │   │   ├── home/
│   │   │   │   ├── view_models/home_view_model.dart
│   │   │   │   ├── widgets/home_screen.dart
│   │   │   ├── calendar/
│   │   │   │   ├── view_models/calendar_view_model.dart
│   │   │   │   ├── widgets/calendar_screen.dart
│   │   │   ├── settings/
│   │   │   │   ├── view_models/settings_view_model.dart
│   │   │   │   ├── widgets/settings_screen.dart
│   │   │   ├── materials/
│   │   │   │   ├── view_models/materials_view_model.dart
│   │   │   │   ├── widgets/materials_screen.dart
│   │   │   ├── stud_space/
│   │   │   │   ├── view_models/stud_space_view_model.dart
│   │   │   │   ├── widgets/stud_space_screen.dart
│   │   │   ├── profile/
│   │   │       ├── view_models/profile_view_model.dart
│   │   │       ├── widgets/profile_screen.dart
│   ├── utils/
│   │   ├── command.dart             # Патерн Command для дій (наприклад, створення цілі)
│   │   ├── image_error_listener.dart # Обробка помилок зображень
│   ├── main.dart                    # Вибір середовища
│   ├── main_development.dart        # Розробницьке середовище
│   ├── main_staging.dart            # Тестове середовище
├── assets/
│   ├── images/                     # SVG, зображення
│   ├── translations/               # .arb файли для локалізації
├── pubspec.yaml