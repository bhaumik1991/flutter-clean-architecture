import 'package:flutter_clean_arch/domain/entities/product_entity.dart';

class ProductModel extends Product {
  ProductModel({required super.id, required super.title, required super.price});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      price: json['price'],
    );
  }
}
