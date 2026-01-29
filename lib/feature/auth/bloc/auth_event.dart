import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
}

class AuthInitEvent extends AuthEvent {
  const AuthInitEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginEvent extends AuthEvent {
  const AuthLoginEvent(this.body);
  final dynamic body;

  @override
  List<Object?> get props => [body];
}
