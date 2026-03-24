import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient(String baseUrl) : dio = Dio(BaseOptions(baseUrl: baseUrl));

  Future<dynamic> get(String path) async {
    final response = await dio.get(path);
    return response.data;
  }

  Future<dynamic> post(String path, dynamic data) async {
    final response = await dio.post(path, data: data);
    return response.data;
  }
}
