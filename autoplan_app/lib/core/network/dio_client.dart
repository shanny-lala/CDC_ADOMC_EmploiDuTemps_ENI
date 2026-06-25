import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'auth_interceptor.dart';

part 'dio_client.g.dart';

@riverpod
Dio dioClient(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'http://localhost:3000/api', // Adjust in production
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 30), // Solver might take long, but we do polling
    ),
  );

  dio.interceptors.add(AuthInterceptor(dio));
  
  // Add logging interceptor in dev
  dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));

  return dio;
}
