import 'package:http/http.dart' as http;
import 'dart:convert';
import 'Response.dart';
import '../env.dart';
import '../models/ApiResponse.dart';
import '../exceptions/exceptions.dart';


class ApiService {
    final String baseUrl = Env.baseUrl;

  Future<ApiResponse<T>> get<T>(String endpoint, T Function(Map<String, dynamic>) fromJson, {String? token, Map<String, String>? queryParams}) async {
    final url = Uri.parse('$baseUrl$endpoint').replace(queryParameters: queryParams);
    final headers = <String, String>{
      'Content-Type': 'application/json', 'Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    final response = await http.get(url, headers: headers);
    final handled = Response.handle(response);
    return ApiResponse<T>.fromJson(handled, fromJson);
  }

  Future<ApiResponse<T>> post<T>(String endpoint, Map<String, dynamic> body, T Function(Map<String, dynamic>) fromJson, {String? token}) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = <String, String>{
      'Content-Type': 'application/json','Accept': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    final response = await http.post(url, headers: headers, body: jsonEncode(body));
    final handled = Response.handle(response);
    return ApiResponse<T>.fromJson(handled, fromJson);
  }
}
