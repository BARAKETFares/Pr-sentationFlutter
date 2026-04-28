import 'package:equatable/equatable.dart';
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object> get props => [];
}
class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}
class LoginSuccess extends LoginState {
  final String email;

  const LoginSuccess(this.email);

  @override
  List<Object> get props => [email]; // Equatable compare cet email
}

class LoginError extends LoginState {
  final String message;

  const LoginError(this.message);

  @override
  List<Object> get props => [message];
}

class LoginPasswordVisibilityChanged extends LoginState {
  final bool isVisible;

  const LoginPasswordVisibilityChanged({required this.isVisible});

  @override
  List<Object> get props => [isVisible];
}
