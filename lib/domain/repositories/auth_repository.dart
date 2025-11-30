import 'package:flutter_clean_arch/domain/entities/user_entity.dart';

abstract class AuthRepository{
  Future<User> login(String email, String password);
}