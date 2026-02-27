import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();
  @override
  List<Object?> get props => [];
}

class CheckAuthEvent extends AuthEvent {
  const CheckAuthEvent();
}

class LoginEvent extends AuthEvent {
  final String emailOrUsername;
  final String password;
  const LoginEvent({required this.emailOrUsername, required this.password});
  @override
  List<Object?> get props => [emailOrUsername, password];
}

class RegisterEvent extends AuthEvent {
  final String username;
  final String displayName;
  final String email;
  final String password;
  const RegisterEvent({
    required this.username,
    required this.displayName,
    required this.email,
    required this.password,
  });
  @override
  List<Object?> get props => [username, displayName, email, password];
}

class LogoutEvent extends AuthEvent {
  const LogoutEvent();
}

class LoginWithGoogleEvent extends AuthEvent {
  const LoginWithGoogleEvent();
}
