import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'api_endpoints.dart';

class ApiClient {
  static ApiClient? _instance;
  late Dio _dio;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  
  static const String _tokenKey = 'auth_token';
  
  ApiClient._() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
    ));
    
    _setupInterceptors();
  }
  
  static ApiClient get instance {
    _instance ??= ApiClient._();
    return _instance!;
  }
  
  Dio get dio => _dio;
  
  void _setupInterceptors() {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Add auth token to requests
          final token = await _storage.read(key: _tokenKey);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          
          // Log request
          _logRequest(options);
          
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // Log response
          _logResponse(response);
          
          return handler.next(response);
        },
        onError: (error, handler) {
          // Log error
          _logError(error);
          
          // Handle specific errors
          if (error.response?.statusCode == 401) {
            // Token expired or invalid - clear token
            _storage.delete(key: _tokenKey);
          }
          
          return handler.next(error);
        },
      ),
    );
  }
  
  void _logRequest(RequestOptions options) {
    print('╔══════════════════════════════════════════════════════════════');
    print('║ REQUEST: ${options.method} ${options.uri}');
    print('║ Headers: ${options.headers}');
    if (options.data != null) {
      print('║ Body: ${options.data}');
    }
    print('╚══════════════════════════════════════════════════════════════');
  }
  
  void _logResponse(Response response) {
    print('╔══════════════════════════════════════════════════════════════');
    print('║ RESPONSE: ${response.statusCode} ${response.requestOptions.uri}');
    print('║ Data: ${response.data}');
    print('╚══════════════════════════════════════════════════════════════');
  }
  
  void _logError(DioException error) {
    print('╔══════════════════════════════════════════════════════════════');
    print('║ ERROR: ${error.response?.statusCode} ${error.requestOptions.uri}');
    print('║ Message: ${error.message}');
    print('║ Response: ${error.response?.data}');
    print('╚══════════════════════════════════════════════════════════════');
  }
  
  // Token management
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }
  
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
  
  Future<void> clearToken() async {
    await _storage.delete(key: _tokenKey);
  }
  
  Future<bool> hasToken() async {
    final token = await _storage.read(key: _tokenKey);
    return token != null && token.isNotEmpty;
  }
  
  // Generic request methods
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.get<T>(path, queryParameters: queryParameters, options: options);
  }
  
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.post<T>(path, data: data, queryParameters: queryParameters, options: options);
  }
  
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.put<T>(path, data: data, queryParameters: queryParameters, options: options);
  }
  
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return _dio.delete<T>(path, data: data, queryParameters: queryParameters, options: options);
  }
}
