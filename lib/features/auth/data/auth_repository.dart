import 'package:dio/dio.dart';
import '../../../core/api/api_client.dart';
import '../data/user_model.dart';

class AuthRepository {
  final ApiClient _apiClient;

  AuthRepository(this._apiClient);

  /// Sends login credentials to FakeStoreAPI and returns an auth token
  Future<String> login(String username, String password) async {
    try {
      final response = await _apiClient.post('/auth/login', {
        'username': username,
        'password': password,
      });

      // FakeStoreAPI returns a token JSON object: {"token": "..."}
      return response.data['token'];
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    } catch (e) {
      throw 'An unexpected login error occurred.';
    }
  }

  /// Fetches user profile data by User ID
  Future<UserModel> getUserProfile(int userId) async {
    try {
      final response = await _apiClient.get('/users/$userId');
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _apiClient.handleError(e);
    } catch (e) {
      throw 'Failed to load user profile.';
    }
  }
}
