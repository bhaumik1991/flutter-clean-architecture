import 'package:flutter_clean_arch/domain/entities/product_entity.dart';

abstract class ProductRepository{
  Future<List<Product>> getProducts(String token);
}