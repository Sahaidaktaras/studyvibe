import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

import 'config/dependencies.dart';
import 'main.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
/// Uses local data.

void main() async  {

  Logger.root.level = Level.ALL;
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MultiProvider(providers: providersOnline, child: const MainApp()));

//   // Перехоплення необроблених помилок Flutter
//   FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
//
//
//   PlatformDispatcher.instance.onError = (error, stack) {
//     FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
//     return true;
//   };
//

// }
// class CrashTestPage extends StatelessWidget {
//   const CrashTestPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Crashlytics Test')),
//       body: Center(
//         child: ElevatedButton(
//           onPressed: () {
//             FirebaseCrashlytics.instance.crash();
//           },
//           child: const Text('gener errror'),
//         ),
//       ),
//     );
//   }
}
