import 'package:dio/dio.dart';

class ApiClient {
  ApiClient({required String baseUrl, String? accessToken})
      : dio = Dio(BaseOptions(
          baseUrl: baseUrl,
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 15),
          headers: {'Accept': 'application/json'},
        )) {
    if (accessToken != null) {
      dio.options.headers['Authorization'] = 'Bearer $accessToken';
    }
  }
  final Dio dio;

  Future<Response<T>> get<T>(String path) => dio.get<T>(path);
  Future<Response<T>> post<T>(String path, {Object? data}) => dio.post<T>(path, data: data);
  Future<Response<T>> patch<T>(String path, {Object? data}) => dio.patch<T>(path, data: data);
}
