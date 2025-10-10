// Copyright 2024 The Flutter team. All rights reserved.
// Use of this source code is governed by a BSD-style license that can be
// found in the LICENSE file.

import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  const factory User({

    required String name,
    required String picture,

  }) = _User;

  factory User.fromJson(Map<String, Object?> json) => _$UserFromJson(json);
}