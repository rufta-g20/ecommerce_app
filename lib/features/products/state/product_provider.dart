import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/state/auth_provider.dart';
import '../data/product_model.dart';
import '../data/product_repository.dart';

// Repository Provider
final productRepositoryProvider = Provider((ref) {
  return ProductRepository(ref.read(apiClientProvider));
});

// Category State
final selectedCategoryProvider = StateProvider<String>((ref) => 'All');

// Search Query State
final searchQueryProvider = StateProvider<String>((ref) => '');

// Fetches raw product list from API
final productListFutureProvider = FutureProvider<List<ProductModel>>((
  ref,
) async {
  final repository = ref.read(productRepositoryProvider);
  return repository.getProducts();
});

// Fetches categories from API
final categoriesFutureProvider = FutureProvider<List<String>>((ref) async {
  final repository = ref.read(productRepositoryProvider);
  final categories = await repository.getCategories();
  return ['All', ...categories];
});

// Filtered products provider (combines search bar query + selected category filter)
final filteredProductsProvider = Provider<AsyncValue<List<ProductModel>>>((
  ref,
) {
  final productsAsync = ref.watch(productListFutureProvider);
  final selectedCategory = ref.watch(selectedCategoryProvider);
  final searchQuery = ref.watch(searchQueryProvider).toLowerCase();

  return productsAsync.whenData((products) {
    return products.where((product) {
      final matchesCategory =
          selectedCategory == 'All' ||
          product.category.toLowerCase() == selectedCategory.toLowerCase();
      final matchesSearch = product.title.toLowerCase().contains(searchQuery);
      return matchesCategory && matchesSearch;
    }).toList();
  });
});
