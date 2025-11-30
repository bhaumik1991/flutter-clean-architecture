import 'package:flutter_clean_arch/domain/entities/user_entity.dart';

class UserModel extends User{
  UserModel({required super.id, required super.name, required super.token});


  factory UserModel.fromJson(Map<String, dynamic> json){
    return UserModel(
      id: json['id'],
      name: json['name'],
      token: json['token']
    );
  }
}