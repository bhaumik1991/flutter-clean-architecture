import 'package:flutter_clean_arch/data/datasources/auth_api.dart';
import 'package:flutter_clean_arch/domain/entities/user_entity.dart';
import 'package:flutter_clean_arch/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository{

  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<User> login(String email, String password){
    return remoteDataSource.login(email, password);
  }
}