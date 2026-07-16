import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../model/product_model.dart';
part 'products_provider.g.dart';

const List<ProductModel> allProducts = [
  ProductModel(
    id: '1',
    image: 'assets/images/samsung.jpeg',
    name: 'Samsung Galaxy S26 Ultra',
    price: 1299.99,
  ),
  ProductModel(
    id: '2',
    image: 'assets/images/mag.jpeg',
    name: 'Apple MacBook Neo',
    price: 599.00,
  ),
  ProductModel(
    id: '3',
    image: 'assets/images/cam_sony.jpeg',
    name: 'Sony WF-1000XM6 Wireless Earbuds',
    price: 329.99,
  ),
  ProductModel(
    id: '4',
    image: 'assets/images/images (2).jpeg',
    name: 'Roku 4K ',
    price: 44.00,
  ),
  ProductModel(
    id: '5',
    image: 'assets/images/ps5.jpeg',
    name: 'PlayStation 5 Pro',
    price: 699.99,
  ),
  ProductModel(
    id: '6',
    image: 'assets/images/watch.jpeg',
    name: 'Apple Watch Series 11',
    price: 399.00,
  ),
  ProductModel(
    id: '7',
    image: 'assets/images/Streaming Stick.webp',
    name: 'GoPro Mission One',
    price: 599.99,
  ),

  ProductModel(
    id: '8',
    image: 'assets/images/stick.jpeg',
    name: 'Dyson V15 Detect Cordless Vacuum',
    price: 749.99,
  ),

  ProductModel(
    id: '9',
    image: 'assets/images/vr.jpeg',
    name: 'Meta Quest 3 VR Headset',
    price: 499.99,
  ),
  ProductModel(
    id: '10',
    image: 'assets/images/paper.jpeg',
    name: 'Amazon Kindle Paperwhite',
    price: 149.99,
  ),
];

// final productsProvider = Provider((ref) {
//   return allProducts;
// });

// final reducedProductsProvider = Provider((ref) {
//   return allProducts.where((product) {
//     return product.price > 100;
//   }).toList();
// });

@riverpod
List<ProductModel> products(Ref ref) {
  return allProducts;
}

@riverpod
List<ProductModel> reducedProducts(Ref ref) {
  return allProducts.where((product) {
    return product.price > 100;
  }).toList();
}
