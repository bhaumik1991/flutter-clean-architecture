import 'package:flutter_clean_arch/domain/entities/product_entity.dart';
import 'package:flutter_clean_arch/domain/repositories/product_repository.dart';

class GetProductUseCase{
  ProductRepository repository;

  GetProductUseCase(this.repository);

  Future<List<Product>> call(String token){
    return repository.getProducts(token);
  }
}