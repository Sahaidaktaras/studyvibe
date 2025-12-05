import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

// repositories
import '../data/repositories/auth/auth_repository.dart';
import '../data/repositories/auth/auth_repository_dev.dart';
import '../data/repositories/auth/auth_repository_firebase.dart';
import '../data/repositories/goals/goals_repository.dart';
import '../data/repositories/goals/goals_repository_dev.dart';
import '../data/repositories/goals/goals_repository_firebase.dart';
import '../data/repositories/user/user_repository.dart';
import '../data/repositories/user/user_repository_firebase.dart';
import '../data/repositories/user/user_repository.local.dart';

// services
import '../data/services/local/local_data_service.dart';
import 'package:studyvibe/data/services/shared_preferences_service.dart';

// view models
import '../ui/home/view_models/home_view_model.dart';
import '../ui/calendar/view_models/calendar_view_model.dart';
import '../ui/auth/signup/view_models/signup_view_model.dart';
import '../ui/auth/login/view_models/login_view_model.dart';
import '../ui/home/view_models/add_goal_view_model.dart';
import '../ui/settings/view_models/settings_view_model.dart';
import '../ui/materials/view_models/materials_view_model.dart';
import '../ui/stud_space/view_models/stud_space_view_model.dart';
import '../ui/profile/view_models/profile_view_model.dart';
import '../ui/core/themes/switcher_theme.dart';

// ... (типи Command/Result і т.д. не показані тут, але потрібні у VM)

// --- Локальний режим ---
List<SingleChildWidget> get providersLocal {
  return [
    // --- SERVICES & REPOSITORIES (Data Layer) ---
    Provider<LocalDataService>(
      create: (_) => LocalDataService(),
    ),
    Provider<AuthRepository>(
      create: (_) => AuthRepositoryDev(),
    ),
    Provider<GoalsRepository>(
      create: (context) => GoalRepositoryDev(
        context.read<LocalDataService>(),
      ),
    ),
    Provider<UserRepository>(
      create: (context) => UserRepositoryLocal(
          localDataService:context.read<LocalDataService>()
      ),
    ),
    // --- VIEW MODELS (Presentation Layer) ---

    // Auth
    ChangeNotifierProvider(
      create: (context) => SignupViewModel(
        authRepository: context.read<AuthRepository>(),
        userRepository: context.read<UserRepository>(),
      ),
    ),
    ChangeNotifierProvider(
      create: (context) => LoginViewModel(
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    // Goals/Home
    ChangeNotifierProvider(
      create: (context) => HomeViewModel(
        context.read<GoalsRepository>(),
      )..loadGoals(),
    ),

    //  AddGoalViewModel
    ChangeNotifierProvider(
      create: (context) => AddGoalViewModel(
        goalsRepository: context.read<GoalsRepository>(), // Інжектимо GoalsRepository
      ),
    ),

    // Others
    ChangeNotifierProvider(create: (_) => CalendarViewModel()),
    ChangeNotifierProvider(
      create: (context) => SettingsViewModel(
        authRepository: context.read<AuthRepository>(),
      ),
    ),
    ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
    ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
    ChangeNotifierProvider(create: (context) => ProfileViewModel(
        userRepository:context.read<UserRepository>())),
    ChangeNotifierProvider(create: (_) => ThemeNotifier()),
  ];
}


List<SingleChildWidget> get providersOnline {
  return [
    Provider<SharedPreferencesService>(
      create: (_) => SharedPreferencesService(),
    ),
    Provider<LocalDataService>(
      create: (_) => LocalDataService(),
    ),
    Provider<AuthRepository>(
      create: (context) => AuthRepositoryFirebase(
        sharedPreferencesService: context.read<SharedPreferencesService>(),
      ),
    ),
    Provider<GoalsRepository>(
      create: (_) => GoalsRepositoryFirebase(),
    ),
    Provider<UserRepository>(
      create: (_) => UserRepositoryFirebase(),
    ),
    // --- VIEW MODELS (Presentation Layer) ---

    // Auth
    ChangeNotifierProvider(
      create: (context) => SignupViewModel(
        authRepository: context.read<AuthRepository>(),
        userRepository: context.read<UserRepository>(),
      ),
    ),

    ChangeNotifierProvider(
      create: (context) => LoginViewModel(
        authRepository: context.read<AuthRepository>(),
      ),
    ),

    // Goals/Home
    ChangeNotifierProvider(
      create: (context) => HomeViewModel(
        context.read<GoalsRepository>(),
      )..loadGoals(),
    ),

    // ДОДАНО: AddGoalViewModel
    ChangeNotifierProvider(
      create: (context) => AddGoalViewModel(
        goalsRepository: context.read<GoalsRepository>(),
      ),
    ),


    ChangeNotifierProvider(create: (_) => CalendarViewModel()),
    ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
    ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
    ChangeNotifierProvider(create: (context) => ProfileViewModel(
        userRepository:context.read<UserRepository>())..loadUserProfile()),

    // Theme/Settings
    ChangeNotifierProvider(
      create: (context) => ThemeNotifier(
        sharedPreferencesService: context.read<SharedPreferencesService>(),
      ),
    ),
    ChangeNotifierProvider(
      create: (context) => SettingsViewModel(
        authRepository: context.read<AuthRepository>(),
      ),
    ),
  ];
}
