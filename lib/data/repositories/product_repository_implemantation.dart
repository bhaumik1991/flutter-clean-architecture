import 'package:flutter_clean_arch/data/datasources/product_api.dart';
import 'package:flutter_clean_arch/domain/entities/product_entity.dart';
import 'package:flutter_clean_arch/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository{
  ProductRemoteDataSource productRemoteDataSource;

  ProductRepositoryImpl(this.productRemoteDataSource);

  Future<List<Product>> getProducts(String token){
    return productRemoteDataSource.getProducts(token);
  }
}