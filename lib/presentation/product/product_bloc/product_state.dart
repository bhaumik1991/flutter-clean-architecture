import 'package:flutter_clean_arch/domain/entities/product_entity.dart';

class ProductState{}

class ProductInitial extends ProductState{}
class ProductLoading extends ProductState{}
class ProductLoaded extends ProductState{
  final List<Product> products;
  ProductLoaded(this.products);
}
class ProductError extends ProductState{
  final String errorMsg;
  ProductError(this.errorMsg);
}
