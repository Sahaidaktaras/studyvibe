import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';


// repositories
import '../data/repositories/auth/auth_repository.dart';
import '../data/repositories/auth/auth_repository_dev.dart';
import '../data/repositories/auth/auth_repository_firebase.dart';
import '../data/repositories/goals/goals_repository.dart';
import '../data/repositories/goals/goals_repository_dev.dart';

// services
import '../data/services/local/local_data_service.dart';
import 'package:studyvibe/data/services/shared_preferences_service.dart';

// view models
import '../ui/home/view_models/home_view_model.dart';
import '../ui/calendar/view_models/calendar_view_model.dart';
import '../ui/auth/signup/view_models/signup_view_model.dart';
import '../ui/auth/login/view_models/login_view_model.dart';
import '../ui/add_goal/view_models/add_goal_view_model.dart';
import '../ui/settings/view_models/settings_view_model.dart';
import '../ui/materials/view_models/materials_view_model.dart';
import '../ui/stud_space/view_models/stud_space_view_model.dart';
import '../ui/profile/view_models/profile_view_model.dart';
import '../ui/core/themes/switcher_theme.dart';

List<SingleChildWidget> get providersLocal {
  return [
    Provider<LocalDataService>(
      create: (_) => LocalDataService(),
    ),
    ChangeNotifierProvider<AuthRepository>(
      create: (_) => AuthRepositoryDev(),
    ),
    ChangeNotifierProvider<GoalsRepository>(
      create: (context) {
        final service = context.read<LocalDataService>();
        return GoalRepositoryDev(service)..fetchGoals();
      },
    ),
    ChangeNotifierProvider(create: (_) => SignupViewModel(authRepository: AuthRepositoryDev())),
    ChangeNotifierProvider(create: (_) => LoginViewModel(authRepository: AuthRepositoryDev())),
    ChangeNotifierProvider(create: (context) => HomeViewModel(context.read<GoalsRepository>())),
    ChangeNotifierProvider(create: (_) => CalendarViewModel()),
    ChangeNotifierProvider(create: (_) => SettingsViewModel(authRepository: AuthRepositoryDev())),
    ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
    ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
    ChangeNotifierProvider(create: (_) => ProfileViewModel()),
    ChangeNotifierProvider(create: (_) => ThemeNotifier()),

  ];
}

List<SingleChildWidget> get providersOnline {
  return [
    Provider<SharedPreferencesService>(
      create: (_) => SharedPreferencesService(),
    ),

    ChangeNotifierProvider<AuthRepository>(
      create: (context) => AuthRepositoryFirebase(
        sharedPreferencesService: context.read<SharedPreferencesService>(),
      ),
    ),

    ChangeNotifierProxyProvider<AuthRepository, SignupViewModel>(
      create: (_) => SignupViewModel(
        authRepository: AuthRepositoryFirebase(
          sharedPreferencesService: SharedPreferencesService(),
        ),
      ),
      update: (_, authRepo, __) => SignupViewModel(authRepository: authRepo),
    ),

    ChangeNotifierProxyProvider<AuthRepository, LoginViewModel>(
      create: (_) => LoginViewModel(
        authRepository: AuthRepositoryFirebase(
          sharedPreferencesService: SharedPreferencesService(),
        ),
      ),
      update: (_, authRepo, __) => LoginViewModel(authRepository: authRepo),
    ),
    ChangeNotifierProvider<GoalsRepository>(
      create: (context) {
        final service = context.read<LocalDataService>();
        return GoalRepositoryDev(service)..fetchGoals();
      },
    ),

    ChangeNotifierProvider(create: (_) => CalendarViewModel()),
    ChangeNotifierProvider(create: (context) => HomeViewModel(context.read<GoalsRepository>())),
    ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
    ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
    ChangeNotifierProvider(create: (_) => ProfileViewModel()),

    ChangeNotifierProxyProvider<SharedPreferencesService, ThemeNotifier>(
      create: (context) => ThemeNotifier(
        sharedPreferencesService: context.read<SharedPreferencesService>(),
      ),
      update: (_, prefs, __) => ThemeNotifier(sharedPreferencesService: prefs),
    ),

    ChangeNotifierProxyProvider<AuthRepository, SettingsViewModel>(
      create: (context) => SettingsViewModel(
        authRepository: context.read<AuthRepository>(),
      ),
      update: (_, authRepo, __) => SettingsViewModel(authRepository: authRepo),
    ),
  ];
}
