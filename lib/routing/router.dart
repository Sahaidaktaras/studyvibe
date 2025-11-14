import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyvibe/ui/settings/view_models/settings_view_model.dart';
import 'package:studyvibe/ui/settings/widgets/settings_screen.dart';
import '../data/repositories/auth/auth_repository.dart';
import '../ui/navigation/widgets/navigation_screen.dart';
import '../ui/auth/login/view_models/login_view_model.dart';
import '../ui/auth/login/widgets/login_screen.dart';
import '../ui/auth/signup/widgets/signup_screen.dart';
import '../ui/auth/signup/view_models/signup_view_model.dart';
import '../ui/home/widgets/home_screen.dart';
import '../ui/home/view_models/home_view_model.dart';
import '../ui/calendar/widgets/calendar_screen.dart';
import '../ui/calendar/view_models/calendar_view_model.dart';
import '../ui/materials/widgets/materials_screen.dart';
import '../ui/materials/view_models/materials_view_model.dart';
import '../ui/stud_space/widgets/stud_space_screen.dart';
import '../ui/stud_space/view_models/stud_space_view_model.dart';
import '../ui/profile/widgets/profile_screen.dart';
import '../ui/profile/view_models/profile_view_model.dart';
import 'routes.dart';

GoRouter router(AuthRepository authRepository) => GoRouter(
  initialLocation: AppRoutes.login,
  debugLogDiagnostics: true,
  redirect: _redirect,
  refreshListenable: authRepository,
  routes: [
    // router.dart
    // GoRoute(
    //   path: AppRoutes.login,
    //   builder: (context, state) => LoginScreen(
    //     viewModel: context.read<LoginViewModel>(),
    //   ),
    // ),
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => LoginScreen(
        viewModel: LoginViewModel(authRepository: context.read()),
      ),
    ),
    GoRoute(
      path: AppRoutes.singup,
      builder: (context, state) => SignupScreen(viewModel: context.read<SignupViewModel>()),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return NavigationScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.home,
              builder: (context, state) => HomeScreen(viewModel: context.read<HomeViewModel>()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => ProfileScreen(viewModel: context.read<ProfileViewModel>()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.calendar,
              builder: (context, state) => CalendarScreen(viewModel: context.read<CalendarViewModel>()),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.studSpace,
              builder: (context, state) => StudSpaceScreen(viewModel: context.read<StudSpaceViewModel>()),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.materials,
              builder: (context, state) => MaterialsScreen(viewModel: context.read<MaterialsViewModel>()),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.settings,
              builder: (context, state) => SettingsScreen(viewModel: context.read<SettingsViewModel>()),
            ),
          ],
        ),
      ],
    ),
  ],
);

Future<String?> _redirect(BuildContext context, GoRouterState state) async {

  final loggedIn = await context.read<AuthRepository>().isAuthenticated;
  final isAuthPath = state.matchedLocation == AppRoutes.login || state.matchedLocation == AppRoutes.singup;

  if (!loggedIn && !isAuthPath) {
    return AppRoutes.login;
  }
  if (loggedIn && isAuthPath) {
    return AppRoutes.home;
  }
  return null;
}