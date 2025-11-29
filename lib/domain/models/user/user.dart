import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
part 'user.g.dart';

@freezed
class User with _$User {
  // Додаємо explicitToJson: true, щоб вкладені об'єкти (якщо будуть) правильно серіалізувалися
  @JsonSerializable(explicitToJson: true)
  const factory User({
    required String id,
    required String firstName,
    required String lastName,
    String? about,
    String? picture,
  }) = _User;

  factory User.fromJson(Map<String, Object?> json) => _$UserFromJson(json);
}