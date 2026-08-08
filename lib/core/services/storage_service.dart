import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // Keys used to identify saved items in phone storage
  static const String _tokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';
  static const String _cartKey = 'saved_cart';

  final SharedPreferences prefs;

  StorageService(this.prefs);

  // --- Auth Token Helpers ---
  Future<void> saveToken(String token) async {
    await prefs.setString(_tokenKey, token);
  }

  String? getToken() {
    return prefs.getString(_tokenKey);
  }

  Future<void> saveUserId(int id) async {
    await prefs.setInt(_userIdKey, id);
  }

  int? getUserId() {
    return prefs.getInt(_userIdKey);
  }

  // Clear session when logging out
  Future<void> clearAuth() async {
    await prefs.remove(_tokenKey);
    await prefs.remove(_userIdKey);
  }

  // --- Cart Helpers ---
  Future<void> saveCartRaw(String cartJson) async {
    await prefs.setString(_cartKey, cartJson);
  }

  String? getCartRaw() {
    return prefs.getString(_cartKey);
  }
}
