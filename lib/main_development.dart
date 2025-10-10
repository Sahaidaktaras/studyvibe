import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:provider/provider.dart';

import 'config/dependencies.dart';
import 'main.dart';

/// Uses local data.

void main() {
  Logger.root.level = Level.ALL;

  runApp(MultiProvider(providers: providersLocal, child: const MainApp()));
}

