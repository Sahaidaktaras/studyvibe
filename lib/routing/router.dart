import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../data/repositories/auth/auth_repository.dart';

//all screens
import '../ui/main_screen.dart';

import '../ui/auth/login/view_models/login_view_model.dart';
import '../ui/auth/login/widgets/login_screen.dart';

import '../ui/calendar/widgets/calendar_screen.dart';
import '../ui/calendar/view_models/calendar_view_model.dart';

import '../ui/home/view_models/home_view_model.dart';
import '../ui/home/widgets/home_screen.dart';

import 'routes.dart';

/// Top go_router entry point.
///
/// Listens to changes in [AuthRepository] to redirect the user
/// to /login when the user logs out.
GoRouter router(AuthRepository authRepository) => GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: true,
  redirect: _redirect,
  refreshListenable: authRepository,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) {
        return LoginScreen(
          viewModel: LoginViewModel(authRepository: context.read()),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) {
        final viewModel = HomeViewModel(
          //bookingRepository: context.read(),
          //userRepository: context.read(),
        );
        return HomeScreen(viewModel: viewModel);
      },
      routes: [
        GoRoute(
          path: AppRoutes.calendar,
          builder: (context, state) {
            final viewModel = CalendarViewModel(
              //continentRepository: context.read(),
              //itineraryConfigRepository: context.read(),
            );
            return CalendarScreen(viewModel: viewModel);
          },
        ),
      ],
    ),
  ],
);

// From https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/redirection.dart
Future<String?> _redirect(BuildContext context, GoRouterState state) async {
  // if the user is not logged in, they need to login
  final loggedIn = await context.read<AuthRepository>().isAuthenticated;
  final loggingIn = state.matchedLocation == AppRoutes.login;
  if (!loggedIn) {
    return AppRoutes.login;
  }
  // if the user is logged in but still on the login page, send them to
  // the home page
  if (loggingIn) {
    return AppRoutes.home;
  }

  // no need to redirect at all
  return null;
}

//   GoRouter router() {
//     return GoRouter(
//       routes: AppRoutes.routes,
//       initialLocation: AppRoutes.home,
//     );
//   }
//   static final routes = [
//     GoRoute(
//       path: home,
//       builder: (context, state) => const MainScreen(initialIndex: 3),
//     ),
//     GoRoute(
//       path: calendar,
//       builder: (context, state) => const MainScreen(initialIndex: 1),
//     ),
//     GoRoute(
//       path: settings,
//       builder: (context, state) => const MainScreen(initialIndex: 0),
//     ),
//     GoRoute(
//       path: materials,
//       builder: (context, state) => const MainScreen(initialIndex: 4),
//     ),
//     GoRoute(
//       path: studSpace,
//       builder: (context, state) => const MainScreen(initialIndex: 2),
//     ),
//     GoRoute(
//       path: profile,
//       builder: (context, state) => const MainScreen(initialIndex: 5),
//     ),
//   ];
// }