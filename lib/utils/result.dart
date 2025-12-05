import 'package:studyvibe/domain/models/user/user.dart';

/// Клас-обгортка для результатів операцій (успіх або помилка)
sealed class Result<T> {
  const Result();

  bool get isOk => this is Ok<T>;
  bool get isError => this is Err<T>;

  T? get value => this is Ok<T> ? (this as Ok<T>).value : null;
  Object? get error => this is Err<T> ? (this as Err<T>).error : null;



  static Result<T> ok<T>(T value) => Ok(value);
  static Result<T> error2<T>(Object error) => Err(error);
}

/// Успішний результат
class Ok<T> extends Result<T> {
  final T value;
  const Ok(this.value);
}

/// Помилка
class Err<T> extends Result<T> {
  final Object error;
  const Err(this.error);
}
