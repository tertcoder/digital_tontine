import 'dart:convert';
import '../config/app_config.dart';
import '../constants/api_endpoints.dart';
import '../errors/exceptions.dart';

/// Mock API client for simulating network requests
class ApiClient {
  final String baseUrl;
  final int connectTimeout;
  final int receiveTimeout;
  
  ApiClient({
    this.baseUrl = AppConfig.baseUrl,
    this.connectTimeout = AppConfig.connectTimeout,
    this.receiveTimeout = AppConfig.receiveTimeout,
  });
  
  /// Simulate GET request
  Future<Map<String, dynamic>> get(
    String endpoint, {
    Map<String, String>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    
    // Mock network error simulation
    if (endpoint.contains('error')) {
      throw const NetworkException('Network connection failed');
    }
    
    // Mock success response
    return {
      'success': true,
      'data': {},
      'message': 'Request successful',
    };
  }
  
  /// Simulate POST request
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, String>? headers,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1200));
    
    // Mock validation error
    if (data != null && data.isEmpty) {
      throw const ValidationException('Request data is required');
    }
    
    return {
      'success': true,
      'data': data ?? {},
      'message': 'Request successful',
    };
  }
  
  /// Simulate PUT request
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? data,
    Map<String, String>? headers,
  }) async {
    await Future.delayed(const Duration(milliseconds: 1000));
    
    return {
      'success': true,
      'data': data ?? {},
      'message': 'Update successful',
    };
  }
  
  /// Simulate DELETE request
  Future<Map<String, dynamic>> delete(String endpoint) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'success': true,
      'message': 'Delete successful',
    };
  }
}