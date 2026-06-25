import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/network/dio_client.dart';

part 'auth_repository.g.dart';

class AuthState {
  final bool isAuthenticated;
  final Map<String, dynamic>? user;

  AuthState({this.isAuthenticated = false, this.user});
}

@riverpod
class AuthRepository extends _$AuthRepository {
  @override
  AuthState build() {
    _loadSession();
    return AuthState();
  }

  Future<void> _loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token');
    
    if (token != null) {
      // In a real app we might validate token or parse JWT here
      state = AuthState(isAuthenticated: true);
    }
  }

  Future<void> login(String email, String password) async {
    final dio = ref.read(dioClientProvider);
    
    try {
      final response = await dio.post('/auth/login', data: {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = response.data;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('access_token', data['accessToken']);
        await prefs.setString('refresh_token', data['refreshToken']);
        
        state = AuthState(isAuthenticated: true, user: data['user']);
      }
    } on DioException catch (e) {
      debugPrint('Login error: ${e.response?.data}');
      throw Exception(e.response?.data['error'] ?? 'Login failed');
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('refresh_token');
    state = AuthState(isAuthenticated: false);
  }
}
