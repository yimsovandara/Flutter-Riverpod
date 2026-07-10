import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/product_model.dart';

const List<ProductModel> allProducts = [
  ProductModel(id: '1', image: '', name: 'Product 1', price: 10),
  ProductModel(id: '2', image: '', name: 'Product 2', price: 20),
  ProductModel(id: '3', image: '', name: 'Product 3', price: 30),
  ProductModel(id: '4', image: '', name: 'Product 4', price: 40),
  ProductModel(id: '5', image: '', name: 'Product 5', price: 50),
  ProductModel(id: '6', image: '', name: 'Product 6', price: 60),
];

final productsProvider = Provider((ref) {
  return allProducts;
});

final reducedProductsProvider = Provider((ref) {
  return allProducts.where((product) {
    return product.price > 20;
  }).toList();
});
final filteredProductsProvider = Provider((ref) {
  return allProducts.where((product) {
    return product.price > 40;
  }).toList();
});
