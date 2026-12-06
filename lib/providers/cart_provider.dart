import 'package:flutter_ecommerce/models/cart_model.dart';
import 'package:flutter_ecommerce/models/dummy_cart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartNotifier extends Notifier<List<CartItem>> {
  // Nilai awal state saat  provider pertama kali di baca
  @override
  List<CartItem> build() => dummyCartItems;

  void toggleSelect(String id) {
    state = [
      for (final item in state)
        if (item.id == id)
          item.copyWith(isSelected: !item.isSelected)
        else
          item,
    ];
  }

  void toggleSelectStore(String storeName) {
    final storeItems = state
        .where((item) => item.storeName == storeName)
        .toList();
    final isAllSelected = storeItems.every((item) => item.isSelected);
    state = [
      for (final item in state)
        if (item.storeName == storeName)
          item.copyWith(isSelected: !isAllSelected)
        else
          item,
    ];
  }

  void toggleSelectAll() {
    final isAllSelected = state.every((item) => item.isSelected);
    state = [
      for (final item in state) item.copyWith(isSelected: !isAllSelected),
    ];
  }

  //+
  void increment(String id) {
    state = [
      for (final item in state)
        if (item.id == id) item.copyWith(quantity: item.quantity + 1) else item,
    ];
  }

  void decrement(String id) {
    state = [
      for (final item in state)
        if (item.id == id && item.quantity > 1)
          item.copyWith(quantity: item.quantity - 1)
        else
          item,
    ];
  }

  void remove(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  void removeSelected() {
    state = state.where((item) => !item.isSelected).toList();
  }
}

final cartProvider = NotifierProvider<CartNotifier, List<CartItem>>(
  CartNotifier.new,
);

final cartCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).length;
});

final isSelectedAllCartItemsProvider = Provider<bool>((ref) {
  final cartItems = ref.watch(cartProvider);
  return cartItems.isNotEmpty && cartItems.every((item) => item.isSelected);
});

final selectedCartItemsProvider = Provider<List<CartItem>>((ref) {
  return ref.watch(cartProvider).where((item) => item.isSelected).toList();
});

final cartTotalPriceProvider = Provider<double>((ref) {
  final selected = ref.watch(selectedCartItemsProvider);
  return selected.fold(0.0, (sum, item) => sum + item.subtotal);
});

final cartTotalSavingProvider = Provider<double>((ref) {
  final selected = ref.watch(selectedCartItemsProvider);
  return selected.fold(0.0, (sum, item) => sum + item.savings);
});

final cartSelectedQuantityProvider = Provider<int>((ref) {
  final selected = ref.watch(selectedCartItemsProvider);
  return selected.fold(0, (sum, item) => sum + item.quantity);
});
