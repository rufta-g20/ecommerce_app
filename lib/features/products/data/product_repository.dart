import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../../../core/api/api_endpoints.dart';
import 'product_model.dart';

class ProductRepository {
  final ApiClient _apiClient;

  ProductRepository(this._apiClient);

  /// Fetches all products from FakeStoreAPI
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.products);
      final List data = response.data;
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    } catch (e) {
      throw 'Failed to load products.';
    }
  }

  /// Fetches available product categories
  Future<List<String>> getCategories() async {
    try {
      final response = await _apiClient.get(ApiEndpoints.categories);
      return List<String>.from(response.data);
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    } catch (e) {
      throw 'Failed to load categories.';
    }
  }
}
