import 'package:flutter_ecommerce/models/data_dummy.dart';
import 'package:flutter_ecommerce/models/product_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

final selectedCategoryProvider = StateProvider<String?>((ref) => 'Semua');

final filteredProductsProvider = Provider<List<ProductModel>>((ref) {
  final category = ref.watch(selectedCategoryProvider);
  if (category == 'Semua') return dummyProducts;
  return dummyProducts.where((p) => p.category == category).toList();
});
