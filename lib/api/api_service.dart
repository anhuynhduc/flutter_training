import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'https://jsonplaceholder.typicode.com',
    connectTimeout: Duration(seconds: 10),
    receiveTimeout: Duration(seconds: 10),
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  ));

  Future<List<dynamic>> fetchData(String url) async {
    try {
      final response = await _dio.get(url);
      return response.data is List ? response.data : [response.data];
    } catch (e) {
      print('Error details: $e');
      if (e is DioException && e.response?.statusCode == 403) {
        print('Rate limit hit, retrying after delay...');
        await Future.delayed(Duration(seconds: 2));
        final response = await _dio.get(url);
        return response.data is List ? response.data : [response.data];
      }
      throw Exception('Failed to fetch data from $url: $e');
    }
  }

  Future<Map<String, dynamic>> createData(String url, Map<String, dynamic> data) async {
    try {
      final response = await _dio.post(url, data: data);
      return response.data;
    } catch (e) {
      print('Error details: $e');
      throw Exception('Failed to create data at $url: $e');
    }
  }

  Future<Map<String, dynamic>> updateData(String url, Map<String, dynamic> data) async {
    try {
      final response = await _dio.put(url, data: data);
      return response.data;
    } catch (e) {
      print('Error details: $e');
      throw Exception('Failed to update data at $url: $e');
    }
  }

  Future<void> deleteData(String url) async {
    try {
      await _dio.delete(url);
    } catch (e) {
      print('Error details: $e');
      throw Exception('Failed to delete data at $url: $e');
    }
  }
}