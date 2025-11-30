import 'package:flutter_clean_arch/domain/entities/user_entity.dart';

class LoginState{}

class LoginInitial extends LoginState{}
class LoginLoading extends LoginState{}
class LoginSuccess extends LoginState{
  final User user;
  LoginSuccess(this.user);
}

class LoginError extends LoginState{
  final String msg;
  LoginError(this.msg);
}