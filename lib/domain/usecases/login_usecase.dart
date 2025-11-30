import 'package:flutter_clean_arch/domain/entities/user_entity.dart';
import 'package:flutter_clean_arch/domain/repositories/auth_repository.dart';

class LoginUseCase{
  final AuthRepository repository;

  LoginUseCase(this.repository);


  Future<User> call(String email, String password){
    return repository.login(email, password);
  }
}