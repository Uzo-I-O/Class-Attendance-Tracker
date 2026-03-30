import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_config.dart';
import 'api_exception.dart';

class ApiClient {
  final http.Client _client;
  String? _jwt;

  ApiClient({http.Client? client})
      : _client = client ?? http.Client();

  void setToken(String token) {
    _jwt = token;
  }

  void clearToken() {
    _jwt = null;
  }

  Future<dynamic> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.parse('${ApiConfig.baseUrl}$path');

    final headers = {
      'Content-Type': 'application/json',
      if (_jwt != null) 'Authorization': 'Bearer $_jwt',
    };

    http.Response response;

    try {
      // 1. Create the request object first
      final requesti = http.Request(method, uri);
      // 2. Add the headers
      requesti.headers.addAll(headers);
      // 3. ONLY set the body if it actually exists
      if (body != null) {
      requesti.body = jsonEncode(body);}
      // 4. Send it
      response = await _client.send(requesti).then(http.Response.fromStream);
    } catch (e) {
      throw ApiException(
        message: 'Network error',
        statusCode: 0,
      );
    }

    final decoded = response.body.isNotEmpty
        ? jsonDecode(response.body)
        : null;

    if (response.statusCode >= 400) {
      throw ApiException(
        message: decoded?['error'] ?? 'Unknown error',
        statusCode: response.statusCode,
      );
    }
    return decoded;
  }

  Future<dynamic> get(String path) {
    return _request('GET', path);
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) {
    return _request('POST', path, body: body);
  }

  Future<dynamic> delete(String path) {
    return _request('DELETE', path);
  }
}