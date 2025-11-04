import 'package:carrito_compras/features/shop/domain/product.dart';
import 'package:flutter_riverpod/legacy.dart';

class ProductNotifier extends StateNotifier<List<Product>> {
  ProductNotifier() : super([]);
  void addProduct(Product product) {
    state = [...state, product];
  }

  void removeProduct(String id) {
    state = state.where((product) => product.id != id).toList();
  }

  void updateQuantity(String id, int quantity) {
    state = state.map((p) {
      if (p.id == id) {
        return p.copyWith(quantity: quantity);
      }
      return p;
    }).toList();
  }
}

final productProvider = StateNotifierProvider<ProductNotifier, List<Product>>((
  ref,
) {
  return ProductNotifier();
});
