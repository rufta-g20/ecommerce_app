import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../products/data/product_model.dart';

// Model for an item in the cart with its quantity
class CartItem {
  final ProductModel product;
  final int quantity;

  CartItem({required this.product, this.quantity = 1});

  CartItem copyWith({ProductModel? product, int? quantity}) {
    return CartItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
    );
  }
}

// Cart Notifier to handle state modifications
class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  // Add item or increment quantity if already in cart
  void addProduct(ProductModel product) {
    final index = state.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      final updatedList = List<CartItem>.from(state);
      updatedList[index] = updatedList[index].copyWith(
        quantity: updatedList[index].quantity + 1,
      );
      state = updatedList;
    } else {
      state = [...state, CartItem(product: product)];
    }
  }

  // Remove single quantity or item entirely
  void removeProduct(ProductModel product) {
    final index = state.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      if (state[index].quantity > 1) {
        final updatedList = List<CartItem>.from(state);
        updatedList[index] = updatedList[index].copyWith(
          quantity: updatedList[index].quantity - 1,
        );
        state = updatedList;
      } else {
        state = state.where((item) => item.product.id != product.id).toList();
      }
    }
  }

  // Clear entire item from cart
  void deleteItem(int productId) {
    state = state.where((item) => item.product.id != productId).toList();
  }

  // Clear cart completely
  void clearCart() {
    state = [];
  }
}

// Global Cart Provider
final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) {
  return CartNotifier();
});

// Computed Provider for Total Cart Price
final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(
    0.0,
    (sum, item) => sum + (item.product.price * item.quantity),
  );
});

// Computed Provider for Total Item Count
final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  return cart.fold(0, (sum, item) => sum + item.quantity);
});
