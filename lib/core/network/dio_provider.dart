import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:logging/logging.dart';

// Shared secure storage provider with platform-specific options
final secureStorageProvider = Provider<FlutterSecureStorage>((ref) {
  if (Platform.isAndroid) {
    return const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
        resetOnError: true,
      ),
    );
  } else if (Platform.isIOS) {
    return const FlutterSecureStorage(
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.first_unlock,
      ),
    );
  }
  return const FlutterSecureStorage();
});

// Simple logger interceptor
class LoggingInterceptor extends Interceptor {
  final _log = Logger('Dio');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _log.info('REQUEST[${options.method}] => PATH: ${options.path}');
    _log.info('Headers: ${options.headers}');
    if (options.queryParameters.isNotEmpty) {
      _log.info('Query Params: ${options.queryParameters}');
    }
    if (options.data != null) {
      _log.info('Body: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _log.info(
        'RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}');
    // _log.info('Response Data: ${response.data}'); // Uncomment for full response logging
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _log.severe(
        'ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}');
    if (err.response?.data != null) {
      _log.severe('Error Data: ${err.response?.data}');
    }
    _log.severe('Error Message: ${err.message}');
    super.onError(err, handler);
  }
}

// Configure your API base URL here
const String apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://your-api-server.com',
);

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(
    baseUrl: apiBaseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    },
  ));

  final storage = ref.read(secureStorageProvider);

  dio.interceptors.add(InterceptorsWrapper(
    onRequest: (options, handler) async {
      final token = await storage.read(key: 'auth_token');
      if (token != null) {
        options.headers['Authorization'] = 'Bearer $token';
      }
      return handler.next(options);
    },
  ));

  dio.interceptors.add(LoggingInterceptor());

  return dio;
});
