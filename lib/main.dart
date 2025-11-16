import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:studyvibe/ui/core/themes/switcher_theme.dart';
import 'package:go_router/go_router.dart';

import 'main_staging.dart' as staging;
import 'main_development.dart' as development;
import 'routing/router.dart';
import 'ui/core/localization/applocalization.dart';
import 'data/services/shared_preferences_service.dart';
import 'ui/core/themes/theme.dart';



void main() {

  //staging.main();
  development.main();
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}
class _MainAppState extends State<MainApp>{
  late final GoRouter _router = router(context.read());
  @override
  Widget build(BuildContext context) {


    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        AppLocalizationDelegate(),
      ],

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: context.watch<ThemeNotifier>().themeMode,
      routerConfig: _router,
    );
  }
}
