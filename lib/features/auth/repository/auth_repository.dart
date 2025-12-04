import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/models/auth.dart';
import '../../../core/network/dio_provider.dart';

class AuthRepository {
  final ApiClient _apiClient;
  final FlutterSecureStorage _storage;

  static const _tokenKey = 'auth_token';
  static const _userKey = 'auth_user';

  AuthRepository(this._apiClient, this._storage);

  Future<AuthResponse> login(String username, String password) async {
    final response = await _apiClient
        .login(AuthRequest(username: username, password: password));
    if (response.success && response.data != null) {
      await _saveSession(response.data!);
      return response.data!;
    } else {
      throw Exception(response.message ?? 'Login failed');
    }
  }

  Future<AuthResponse> register(String username, String password) async {
    final response = await _apiClient.register(
        RegisterRequest(username: username, password: password));
    if (response.success && response.data != null) {
      await _saveSession(response.data!);
      return response.data!;
    } else {
      throw Exception(response.message ?? 'Registration failed');
    }
  }

  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _userKey);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<AuthResponse?> getUser() async {
    final jsonStr = await _storage.read(key: _userKey);
    if (jsonStr != null) {
      try {
        return AuthResponse.fromJson(json.decode(jsonStr));
      } catch (e) {
        // Corrupt data, clear it
        await logout();
      }
    }
    return null;
  }

  /// Validates the current token by making a request to the server.
  /// Returns true if valid, false if token is invalid (401/403).
  /// Returns true for network errors (to keep user logged in when offline).
  Future<bool> validateToken() async {
    try {
      // Try to get favorites - this requires authentication
      final response = await _apiClient.getUserFavorites(page: 0, size: 1);
      return response.success;
    } on DioException catch (e) {
      // Only treat 401/403 as invalid token
      // Network errors should NOT logout the user (keep logged in when offline)
      if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
        return false;
      }
      // Network error, timeout, etc - assume token is still valid
      // User will be logged in but may see offline content
      return true;
    } on SocketException {
      // No network - assume token is still valid
      return true;
    } catch (e) {
      // Other errors - assume token is still valid to avoid logout
      return true;
    }
  }

  Future<void> _saveSession(AuthResponse user) async {
    if (user.token != null) {
      await _storage.write(key: _tokenKey, value: user.token);
    }
    await _storage.write(
        key: _userKey, value: json.encode(user.toJson()));
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
      ref.watch(apiClientProvider), ref.watch(secureStorageProvider));
});
