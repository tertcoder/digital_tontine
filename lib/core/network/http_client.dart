import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../config/api_config.dart';
import '../error/exceptions.dart';

class HttpClient {
  final http.Client _client;
  final SharedPreferences _prefs;

  HttpClient(this._client, this._prefs);

  Future<String?> _getToken() async {
    return _prefs.getString('auth_token');
  }

  Future<void> _saveToken(String token) async {
    await _prefs.setString('auth_token', token);
  }

  Future<void> _removeToken() async {
    await _prefs.remove('auth_token');
  }

  Future<Map<String, dynamic>> get(
    String url, {
    bool requiresAuth = true,
    Map<String, String>? queryParams,
  }) async {
    try {
      final uri = Uri.parse(url).replace(queryParameters: queryParams);
      final headers = await _getHeaders(requiresAuth);

      final response = await _client
          .get(uri, headers: headers)
          .timeout(ApiConfig.receiveTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw ServerException('No internet connection');
    } on http.ClientException {
      throw ServerException('Failed to connect to server');
    } catch (e) {
      throw ServerException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> post(
    String url,
    Map<String, dynamic> body, {
    bool requiresAuth = true,
  }) async {
    try {
      final headers = await _getHeaders(requiresAuth);

      final response = await _client
          .post(
            Uri.parse(url),
            headers: headers,
            body: jsonEncode(body),
          )
          .timeout(ApiConfig.receiveTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw ServerException('No internet connection');
    } on http.ClientException {
      throw ServerException('Failed to connect to server');
    } catch (e) {
      throw ServerException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> put(
    String url,
    Map<String, dynamic> body, {
    bool requiresAuth = true,
  }) async {
    try {
      final headers = await _getHeaders(requiresAuth);

      final response = await _client
          .put(
            Uri.parse(url),
            headers: headers,
            body: jsonEncode(body),
          )
          .timeout(ApiConfig.receiveTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw ServerException('No internet connection');
    } on http.ClientException {
      throw ServerException('Failed to connect to server');
    } catch (e) {
      throw ServerException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, dynamic>> delete(
    String url, {
    bool requiresAuth = true,
  }) async {
    try {
      final headers = await _getHeaders(requiresAuth);

      final response = await _client
          .delete(Uri.parse(url), headers: headers)
          .timeout(ApiConfig.receiveTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw ServerException('No internet connection');
    } on http.ClientException {
      throw ServerException('Failed to connect to server');
    } catch (e) {
      throw ServerException('Network error: ${e.toString()}');
    }
  }

  Future<Map<String, String>> _getHeaders(bool requiresAuth) async {
    if (requiresAuth) {
      final token = await _getToken();
      if (token != null) {
        return ApiConfig.authHeaders(token);
      }
    }
    return ApiConfig.defaultHeaders;
  }

  Map<String, dynamic> _handleResponse(http.Response response) {
    final Map<String, dynamic> responseData;
    
    try {
      responseData = jsonDecode(response.body);
    } catch (e) {
      throw ServerException('Invalid response format');
    }

    switch (response.statusCode) {
      case 200:
      case 201:
        return responseData;
      case 400:
        throw BadRequestException(
          responseData['message'] ?? 'Bad request',
        );
      case 401:
        _removeToken(); // Clear invalid token
        throw UnauthorizedException(
          responseData['message'] ?? 'Unauthorized',
        );
      case 403:
        throw ForbiddenException(
          responseData['message'] ?? 'Forbidden',
        );
      case 404:
        throw NotFoundException(
          responseData['message'] ?? 'Not found',
        );
      case 422:
        throw ValidationException(
          responseData['message'] ?? 'Validation failed',
          responseData['errors'] ?? [],
        );
      case 500:
      default:
        throw ServerException(
          responseData['message'] ?? 'Server error',
        );
    }
  }

  // Auth helper methods
  Future<void> saveAuthToken(String token) => _saveToken(token);
  Future<void> clearAuthToken() => _removeToken();
  Future<bool> hasAuthToken() async => (await _getToken()) != null;
}
