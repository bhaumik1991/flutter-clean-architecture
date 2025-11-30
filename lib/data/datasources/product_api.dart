import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_clean_arch/data/models/product_model.dart';

class ProductRemoteDataSource {
  final Dio dio;

  ProductRemoteDataSource(this.dio);

  Future<List<ProductModel>> getProducts(String token) async {
    final res = await dio.get(
      "/products",
      options: Options(headers: {"Authorization": "Bearer $token"}),
    );

    return (res.data as List)
        .map((json) => ProductModel.fromJson(json))
        .toList();
  }
}
