
import 'dart:convert';
import 'package:flutter/services.dart';
import '../../../config/assets.dart';

import '../../../domain/models/user/user.dart';
class LocalDataService {

  }
  User getUser() {
    return const User(
      name: 'Sofie',
      // For demo purposes we use a local asset
      picture: 'assets/user.jpg',
      about: 'dont give up',
    );
  }
