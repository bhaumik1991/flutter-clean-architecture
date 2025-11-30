import 'package:dio/dio.dart';
import 'package:flutter_clean_arch/data/datasources/auth_api.dart';
import 'package:flutter_clean_arch/data/datasources/product_api.dart';
import 'package:flutter_clean_arch/data/repositories/auth_repository_implementation.dart';
import 'package:flutter_clean_arch/data/repositories/product_repository_implemantation.dart';
import 'package:flutter_clean_arch/domain/usecases/get_product_usecase.dart';
import 'package:get_it/get_it.dart';

import 'domain/usecases/login_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async{
  sl.registerLazySingleton(() => Dio());
  
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl()));
  sl.registerLazySingleton(() => ProductRemoteDataSource(sl()));
  
  sl.registerLazySingleton(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => ProductRepositoryImpl(sl()));

  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => GetProductUseCase(sl()));
  
}