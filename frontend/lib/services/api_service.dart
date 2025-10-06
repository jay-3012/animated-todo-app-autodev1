import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  final String baseUrl;
  final String? token;

  ApiService({required this.baseUrl, this.token});

  Future<http.Response> get(String endpoint) async {
    return await _makeRequest('GET', endpoint);
  }

  Future<http.Response> post(String endpoint, {Map<String, dynamic>? body}) async {
    return await _makeRequest('POST', endpoint, body: body);
  }

  Future<http.Response> put(String endpoint, {Map<String, dynamic>? body}) async {
    return await _makeRequest('PUT', endpoint, body: body);
  }

  Future<http.Response> delete(String endpoint) async {
    return await _makeRequest('DELETE', endpoint);
  }

  Future<http.Response> _makeRequest(
    String method,
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    final url = Uri.parse('$baseUrl$endpoint');
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }

    http.Response response;

    switch (method.toUpperCase()) {
      case 'GET':
        response = await http.get(url, headers: headers);
        break;
      case 'POST':
        response = await http.post(url, headers: headers, body: jsonEncode(body));
        break;
      case 'PUT':
        response = await http.put(url, headers: headers, body: jsonEncode(body));
        break;
      case 'DELETE':
        response = await http.delete(url, headers: headers);
        break;
      default:
        throw Exception('Unsupported HTTP method');
    }

    return response;
  }
}