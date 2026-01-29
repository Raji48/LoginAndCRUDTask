import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable {
  const AuthState();
}

class AuthInitial extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthLoadingState extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthFailureState extends AuthState {
  const AuthFailureState({required this.message});
  final String message;

  @override
  List<Object> get props => [];
}

class AuthSuccessState extends AuthState {
  const AuthSuccessState({required this.resultData});
  final String resultData;
  @override
  List<Object> get props => [];
}
