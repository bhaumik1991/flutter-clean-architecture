import 'package:dio/dio.dart';
import 'package:flutter_clean_arch/data/models/user_model.dart';

class AuthRemoteDataSource{
  final Dio dio;

  AuthRemoteDataSource(this.dio);

  Future<UserModel> login(String email, String password) async{
    final res = await dio.post("/login", data: {
      "email": email,
      "password" : password
    });
    return UserModel.fromJson(res.data);
  }
}