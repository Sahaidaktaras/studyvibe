import 'package:flutter/material.dart';
import '../../../data/services/local/local_data_service.dart' as local;
import '../../../domain/models/user/user.dart';

class ProfileViewModel with ChangeNotifier {
  String get title => 'PROFILE';

  User? get user => _user;
  User? _user;



}