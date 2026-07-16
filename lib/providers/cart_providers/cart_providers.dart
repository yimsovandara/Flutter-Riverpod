import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../model/product_model.dart';
part 'cart_providers.g.dart';

@riverpod
class CartNotifier extends _$CartNotifier {
  @override
  Set<ProductModel> build() {
    return const {};
  }

  void addToCart(ProductModel product) {
    if (!state.contains(product)) {
      state = {...state, product};
    }
  }

  void removeFromCart(ProductModel product) {
    state = state.where((p) => p.id != product.id).toSet();
  }
}

@riverpod
double cartTotal(Ref ref) {
  final cartProducts = ref.watch(cartProvider);
  double total = 0;
  for (ProductModel product in cartProducts) {
    total += product.price;
  }
  return total;
}
