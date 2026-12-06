import 'package:flutter_ecommerce/models/product_model.dart';

class CartItem {
  final ProductModel product;
  final String storeName;
  final String? variant;
  final int quantity;
  final bool isSelected;

  CartItem({
    required this.product,
    required this.storeName,
    this.variant,
    this.quantity = 1,
    this.isSelected  = true,
  });

  String get id => '${product.id}_${variant ?? '-'}';

  double get subtotal => product.price * quantity;
  
  double get savings =>
    ((product.originalPrice ?? product.price) - product.price) * quantity;

  CartItem copyWith({int? quantity, bool? isSelected}) {
    return CartItem(
      product: product, 
      storeName: storeName,
      quantity: quantity ?? this.quantity,
      isSelected: isSelected ?? this.isSelected
      );
  }
}