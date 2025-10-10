// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:go_router/go_router.dart';
// import 'package:studyvibe/ui/auth/login/widgets/login_screen.dart';
// import 'auth/login/widgets/login_screen.dart';
// import 'calendar/widgets/calendar_screen.dart';
// import 'home/widgets/home_screen.dart';
// import 'materials/widgets/materials_screen.dart';
// import 'profile/widgets/profile_screen.dart';
// import 'settings/widgets/settings_screen.dart';
// import 'stud_space/widgets/stud_space_screen.dart';
// import '../ui/home/view_models/home_view_model.dart';
// import '../ui/calendar/view_models/calendar_view_model.dart';
// import '../ui/auth/login/view_models/login_view_model.dart';
// import '../ui/settings/view_models/settings_view_model.dart';
// import '../ui/materials/view_models/materials_view_model.dart';
// import '../ui/stud_space/view_models/stud_space_view_model.dart';
// import '../ui/profile/view_models/profile_view_model.dart';
//
// class NavigationProvider with ChangeNotifier {
//   int _currentIndex = 0;
//   int get currentIndex => _currentIndex;
//
//   void setIndex(int index, BuildContext context) {
//     _currentIndex = index;
//     final routes = [
//       '/settings',
//       '/calendar',
//       '/stud_space',
//       '/',
//       '/materials',
//       '/profile',
//       '/login',
//
//     ];
//     context.go(routes[index]);
//     notifyListeners();
//   }
// }
//
// class MainScreen extends StatelessWidget {
//   final int initialIndex;
//
//   const MainScreen({super.key, this.initialIndex = 0});
//
//   static const _screens = [
//     SettingsScreen(),
//     CalendarScreen(),
//     StudSpaceScreen(),
//     HomeScreen(),
//     MaterialsScreen(),
//     ProfileScreen(),
//     //LoginScreen(viewModel: LoginViewModel),
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<NavigationProvider>(
//       builder: (context, navProvider, child) {
//         final currentIndex = initialIndex != 0 && initialIndex < _screens.length
//             ? initialIndex
//             : navProvider.currentIndex;
//         return Builder(
//           builder: (context) {
//             return Scaffold(
//               body: IndexedStack(
//                 index: currentIndex,
//                 children: [
//                   ChangeNotifierProvider(
//                     create: (_) => SettingsViewModel(),
//                     child: _screens[0],
//                   ),
//                   ChangeNotifierProvider(
//                     create: (_) => CalendarViewModel(),
//                     child: _screens[1],
//                   ),
//                   ChangeNotifierProvider(
//                     create: (_) => StudSpaceViewModel(),
//                     child: _screens[2],
//                   ),
//                   ChangeNotifierProvider(
//                     create: (_) => HomeViewModel(),
//                     child: _screens[3],
//                   ),
//                   ChangeNotifierProvider(
//                     create: (_) => MaterialsViewModel(),
//                     child: _screens[4],
//                   ),
//                   ChangeNotifierProvider(
//                     create: (_) => ProfileViewModel(),
//                     child: _screens[5],
//                   ),
//                 ],
//               ),
//               bottomNavigationBar: BottomNavigationBar(
//                 currentIndex: currentIndex,
//                 onTap: (index) => navProvider.setIndex(index, context),
//                 type: BottomNavigationBarType.fixed,
//                 selectedItemColor: Colors.blue,
//                 unselectedItemColor: Colors.grey,
//                 items: const [
//                   BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.group), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.book), label: ''),
//                   BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
//                 ],
//                 //забрав відступи для лейблів
//                 showSelectedLabels: false,
//                 showUnselectedLabels: false,
//                 iconSize: 30,
//
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }