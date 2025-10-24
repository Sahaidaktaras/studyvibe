import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:studyvibe/data/services/shared_preferences_service.dart';

//repository
import '../data/repositories/auth/auth_repository_dev.dart';
import '../data/repositories/auth/auth_repository_firebase.dart';
import '../data/repositories/auth/auth_repository.dart';
import '../data/repositories/goals/goals_repository.dart';
import '../data/repositories/goals/goals_repository_dev.dart';

import '../data/services/local/local_data_service.dart';

import '../data/services/local/local_data_service.dart';

//ui
import '../ui/home/view_models/home_view_model.dart';
import '../ui/calendar/view_models/calendar_view_model.dart';

import '../ui/auth/singup/view_models/singup_view_model.dart';
import '../ui/auth/singup/widgets/singup_screen.dart';

import '../ui/auth/login/view_models/login_view_model.dart';
import '../ui/auth/login/widgets/login_screen.dart';

import '../ui/add_goal/widgets/add_goal.screen.dart';
import '../ui/add_goal/view_models/add_goal_view_model.dart';

import 'package:firebase_core/firebase_core.dart';
import '../firebase_options.dart';

import '../ui/settings/view_models/settings_view_model.dart';
import '../ui/materials/view_models/materials_view_model.dart';

import '../ui/stud_space/view_models/stud_space_view_model.dart';
import '../ui/profile/view_models/profile_view_model.dart';

List<SingleChildWidget> get providersLocal {
  return[


    ChangeNotifierProvider.value(value: AuthRepositoryDev() as AuthRepository),
    ChangeNotifierProvider(create: (_) => HomeViewModel()),
    ChangeNotifierProvider(create: (_) => CalendarViewModel()),
    ChangeNotifierProvider(create: (_) => SettingsViewModel()),
    ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
    ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
    ChangeNotifierProvider(create: (_) => ProfileViewModel()),
    ChangeNotifierProvider.value(value: GoalsRepositoryDev() as GoalsRepository),

  ];

}

List<SingleChildWidget> get providersOnline {
  return[
    Provider(create: (context) => SharedPreferencesService()),

    ChangeNotifierProvider(
      create: (context) => AuthRepositoryFirebase(
        sharedPreferencesService: context.read(),
      )
      as AuthRepository,
    ),

    ChangeNotifierProvider(
      create: (context) => SignupViewModel(
        authRepository: AuthRepositoryFirebase(
          sharedPreferencesService: context.read(),
        ),
      )
    ),

    ChangeNotifierProvider(create: (_) => HomeViewModel()),
    ChangeNotifierProvider(create: (_) => CalendarViewModel()),
    ChangeNotifierProvider(create: (_) => SettingsViewModel()),
    ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
    ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
    ChangeNotifierProvider(create: (_) => ProfileViewModel()),
    ChangeNotifierProvider.value(value: GoalsRepositoryDev() as GoalsRepository),

  ];

}

// List<ChangeNotifierProvider> configureDependencies() {
//   return [
//     ChangeNotifierProvider(create: (_) => HomeViewModel()),
//     ChangeNotifierProvider(create: (_) => CalendarViewModel()),
//
//     ChangeNotifierProvider(create: (_) => SettingsViewModel()),
//     ChangeNotifierProvider(create: (_) => MaterialsViewModel()),
//     ChangeNotifierProvider(create: (_) => StudSpaceViewModel()),
//     ChangeNotifierProvider(create: (_) => ProfileViewModel()),
//   ];
// }
/// Shared providers for all configurations.
List<SingleChildWidget> _sharedProviders = [
  // Provider(
  //   lazy: true,
  //   create: (context) => BookingCreateUseCase(
  //     destinationRepository: context.read(),
  //     activityRepository: context.read(),
  //     bookingRepository: context.read(),
  //   ),
  // ),
  // Provider(
  //   lazy: true,
  //   create: (context) => BookingShareUseCase.withSharePlus(),
  // ),

];

