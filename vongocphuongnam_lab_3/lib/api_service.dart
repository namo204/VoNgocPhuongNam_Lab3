import 'package:dio/dio.dart';

class ApiService {
  final Dio dio = Dio();

  final String baseUrl = "https://69ddf0e4410caa3d47ba4930.mockapi.io";

  Future<bool> send(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await dio.post("$baseUrl/$endpoint", data: data);
      print("POST Response: ${response.data}");
      return true;
    } catch (e) {
      print("Dio POST error: $e");
      return false;
    }
  }

  Future<List<dynamic>> getList(String endpoint) async {
    try {
      final response = await dio.get("$baseUrl/$endpoint");
      print("GET Response: ${response.data}");
      return response.data;
    } catch (e) {
      print("Dio GET error: $e");
      return [];
    }
  }
}
