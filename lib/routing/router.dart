import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:studyvibe/ui/home/widgets/add_goal.screen.dart';
import 'package:studyvibe/ui/settings/view_models/settings_view_model.dart';
import 'package:studyvibe/ui/settings/widgets/settings_screen.dart';
import '../data/repositories/auth/auth_repository.dart';
import '../ui/navigation/widgets/navigation_screen.dart';
import '../ui/auth/login/view_models/login_view_model.dart';
import '../ui/auth/login/widgets/login_screen.dart';
import '../ui/auth/signup/widgets/signup_screen.dart';
import '../ui/auth/signup/view_models/signup_view_model.dart';
import '../ui/home/widgets/home_screen.dart';
import '../ui/home/widgets/goal_details_screen.dart';
import '../ui/home/widgets/add_goal.screen.dart';
import '../ui/home/view_models/add_goal_view_model.dart';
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
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,
  redirect: _redirect,
  //refreshListenable: authRepository,
  routes: [

    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => LoginScreen(
        viewModel: LoginViewModel(authRepository: context.read()),
      ),
    ),
    GoRoute(
      path: AppRoutes.singup,
      builder: (context, state) => SignupScreen(),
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
              builder: (context, state) => HomeScreen(),
              routes: [
                GoRoute(
                  path: 'goal/:goalId',
                  name: AppRoutes.goal_details,
                  builder: (context, state) {
                    final goalId = state.pathParameters['goalId']!;
                    return GoalDetailsScreen(goalId: goalId);
                  },

                ),
                GoRoute(
                  // Шлях має бути 'add_goal' (без 'goal/'), щоб утворився /home/add_goal
                  path: AppRoutes.add_goal,
                  name: AppRoutes.add_goal,
                  // Оскільки VM читається через context.watch, передавати його не потрібно
                  builder: (context, state) => AddGoalScreen(),
                ),
              ],
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.profile,
              builder: (context, state) => ProfileScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.calendar,
              builder: (context, state) => CalendarScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.studSpace,
              builder: (context, state) => StudSpaceScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.materials,
              builder: (context, state) => MaterialsScreen(),
            ),
          ],
        ),

        StatefulShellBranch(
          routes: [
            GoRoute(
              path: AppRoutes.settings,
              builder: (context, state) => SettingsScreen(),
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