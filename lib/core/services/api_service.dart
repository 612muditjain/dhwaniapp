import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'storage_service.dart';

class ApiService {
  static const String baseUrl = 'https://dhwani-api.coderworldlabs.in/api/app';
  final http.Client _client = http.Client(); // Reuse client for connection pooling

  void _log(String method, String url, {dynamic body, dynamic response, String? error}) {
    if (kDebugMode) {
      print('--- API CALL ---');
      print('Method: $method');
      print('URL: $url');
      if (body != null) print('Request Body: ${jsonEncode(body)}');
      if (response != null) print('Response: $response');
      if (error != null) print('ERROR: $error');
      print('----------------');
    }
  }

  Future<Map<String, String>> _getHeaders() async {
    final token = await StorageService.getToken();
    return {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'User-Agent': 'Flutter-Dhwani-App', // Added for server trust
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  Future<Map<String, dynamic>> _executeRequest(
    String method, 
    String url, 
    {dynamic body}
  ) async {
    try {
      final headers = await _getHeaders();
      http.Response response;

      if (method == 'POST') {
        response = await _client.post(Uri.parse(url), headers: headers, body: jsonEncode(body))
            .timeout(const Duration(seconds: 15));
      } else if (method == 'PUT') {
        response = await _client.put(Uri.parse(url), headers: headers, body: jsonEncode(body))
            .timeout(const Duration(seconds: 15));
      } else {
        response = await _client.get(Uri.parse(url), headers: headers)
            .timeout(const Duration(seconds: 15));
      }

      _log(method, url, body: body, response: response.body);
      return jsonDecode(response.body);
    } on SocketException catch (e) {
      _log(method, url, body: body, error: 'SocketException: ${e.toString()}');
      return {'status': 0, 'message': 'Connection Error. Please check if your Emulator has Internet access.'};
    } on TimeoutException catch (e) {
       _log(method, url, body: body, error: 'TimeoutException: $e');
      return {'status': 0, 'message': 'Request timed out. Server might be slow.'};
    } catch (e) {
      _log(method, url, body: body, error: 'Exception: $e');
      return {'status': 0, 'message': 'Error: $e'};
    }
  }

  // --- REUSED API METHODS ---
  Future<Map<String, dynamic>> register(String name, String mobile, {String email = ''}) async => _executeRequest('POST', '$baseUrl/user/register', body: {"role_type": 1, "name": name, "email": email, "mobile": mobile});
  Future<Map<String, dynamic>> login(String mobile) async => _executeRequest('POST', '$baseUrl/user/login', body: {"role_type": 1, "mobile": mobile});
  
  Future<Map<String, dynamic>> verifyRegisterOtp(String mobile, String otp) async {
    final response = await _executeRequest('POST', '$baseUrl/user/verify-register-otp', body: {"role_type": 1, "mobile": mobile, "otp": otp});
    if (response['status'] == 1 && response['token'] != null) await _saveAuth(response);
    return response;
  }

  Future<Map<String, dynamic>> verifyLoginOtp(String mobile, String otp) async {
    final response = await _executeRequest('POST', '$baseUrl/user/verify-login-otp', body: {"role_type": 1, "mobile": mobile, "otp": otp});
    if (response['status'] == 1 && response['token'] != null) await _saveAuth(response);
    return response;
  }

  Future<void> _saveAuth(dynamic response) async {
    await StorageService.saveToken(response['token']);
    if (response['data'] != null) await StorageService.saveUser(response['data']['_id'], response['data']['name'] ?? 'User');
  }

  Future<Map<String, dynamic>> updateUser(String userId, String name, String email) async => _executeRequest('PUT', '$baseUrl/user/update-user/$userId', body: {"name": name, "email": email});
  Future<Map<String, dynamic>> getCategoryList() async => _executeRequest('GET', '$baseUrl/category/category-list');
  Future<Map<String, dynamic>> getExpertList() async => _executeRequest('GET', '$baseUrl/expert/expert-list');
  Future<Map<String, dynamic>> getExpertsByCategory(String categoryId) async => _executeRequest('GET', '$baseUrl/expert/expert-list-by-category-id/$categoryId');
  Future<Map<String, dynamic>> getExpertById(String expertId) async => _executeRequest('GET', '$baseUrl/expert/expert-by-id/$expertId');
}

// Dummy for compilation if missing
class TimeoutException implements Exception { final String message = "Timeout"; }
