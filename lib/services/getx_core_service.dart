import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'storage_service.dart';

class ApiService extends GetConnect {
  static ApiService get to => Get.find<ApiService>();

  ApiService() : super(timeout: const Duration(seconds: 20));

  final String baseApiUrl = 'https://dummyjson.com';

  final RxBool noInternet = false.obs;
  final RxString errorMessage = ''.obs;

  VoidCallback? onUnauthorized;


  Future<dynamic> getWithoutAuth({
    required String url,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await get(
        _url(url),
        headers: _headers(extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'GET', url, showError: showError);
    } catch (e) {
      return _handleException(e, 'GET', url, showError: showError);
    }
  }

  Future<dynamic> getWithAuth({
    required String url,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await get(
        _url(url),
        headers: _headers(auth: true, extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'GET', url, auth: true, showError: showError);
    } catch (e) {
      return _handleException(e, 'GET', url, showError: showError);
    }
  }


  Future<dynamic> postWithoutAuth({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await post(
        _url(url),
        body,
        headers: _headers(extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'POST', url, showError: showError);
    } catch (e) {
      return _handleException(e, 'POST', url, showError: showError);
    }
  }

  Future<dynamic> postWithAuth({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await post(
        _url(url),
        body,
        headers: _headers(auth: true, extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'POST', url, auth: true, showError: showError);
    } catch (e) {
      return _handleException(e, 'POST', url, showError: showError);
    }
  }


  Future<dynamic> putWithoutAuth({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await put(
        _url(url),
        body,
        headers: _headers(extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'PUT', url, showError: showError);
    } catch (e) {
      return _handleException(e, 'PUT', url, showError: showError);
    }
  }

  Future<dynamic> putWithAuth({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await put(
        _url(url),
        body,
        headers: _headers(auth: true, extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'PUT', url, auth: true, showError: showError);
    } catch (e) {
      return _handleException(e, 'PUT', url, showError: showError);
    }
  }


  Future<dynamic> patchWithoutAuth({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await patch(
        _url(url),
        body,
        headers: _headers(extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'PATCH', url, showError: showError);
    } catch (e) {
      return _handleException(e, 'PATCH', url, showError: showError);
    }
  }

  Future<dynamic> patchWithAuth({
    required String url,
    dynamic body,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await patch(
        _url(url),
        body,
        headers: _headers(auth: true, extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'PATCH', url, auth: true, showError: showError);
    } catch (e) {
      return _handleException(e, 'PATCH', url, showError: showError);
    }
  }


  Future<dynamic> deleteWithoutAuth({
    required String url,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await delete(
        _url(url),
        headers: _headers(extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'DELETE', url, showError: showError);
    } catch (e) {
      return _handleException(e, 'DELETE', url, showError: showError);
    }
  }

  Future<dynamic> deleteWithAuth({
    required String url,
    Map<String, dynamic>? query,
    Map<String, String>? headers,
    bool showError = true,
  }) async {
    try {
      final response = await delete(
        _url(url),
        headers: _headers(auth: true, extra: headers),
        query: _query(query),
      );
      return _handleResponse(response, 'DELETE', url, auth: true, showError: showError);
    } catch (e) {
      return _handleException(e, 'DELETE', url, showError: showError);
    }
  }


  String _url(String url) => url.startsWith('http') ? url : '$baseApiUrl$url';

  Map<String, String> _headers({bool auth = false, Map<String, String>? extra}) {
    final token = StorageService.to.token;
    return {
      'Accept': 'application/json',
      if (auth && token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
      ...?extra,
    };
  }

  Map<String, dynamic>? _query(Map<String, dynamic>? query) {
    if (query == null || query.isEmpty) return null;
    return query.map((key, value) => MapEntry(key, value.toString()));
  }

  dynamic _handleResponse(
    Response response,
    String method,
    String url, {
    bool auth = false,
    bool showError = true,
  }) {
    final code = response.statusCode;

    if (kDebugMode) debugPrint('$method $url :: $code');

    if (code == null) {
      noInternet.value = true;
      errorMessage.value = 'No internet connection';
      if (showError) _showErrorSnackbar(errorMessage.value);
      return null;
    }

    noInternet.value = false;

    dynamic body = response.body;
    if (body is String) {
      try {
        body = jsonDecode(body);
      } catch (_) {}
    }

    if (code >= 200 && code < 300) {
      errorMessage.value = '';
      return body ?? {};
    }

    final message = _extractMessage(body, code);
    errorMessage.value = message;

    if (code == 401 && auth) {
      onUnauthorized?.call();
    }

    if (showError) _showErrorSnackbar(message);
    return null;
  }

  dynamic _handleException(Object e, String method, String url, {bool showError = true}) {
    if (kDebugMode) debugPrint('$method $url :: exception :: $e');

    if (e is TimeoutException) {
      noInternet.value = false;
      errorMessage.value = 'Request timed out. Please try again';
    } else if (e is SocketException) {
      noInternet.value = true;
      errorMessage.value = 'No internet connection';
    } else {
      noInternet.value = false;
      errorMessage.value = 'Something went wrong. Please try again';
    }

    if (showError) _showErrorSnackbar(errorMessage.value);
    return null;
  }

  String _extractMessage(dynamic body, int code) {
    if (body is Map) {
      if (body['message'] is String) return body['message'];
      if (body['error'] is String) return body['error'];
      if (body['msg'] is String) return body['msg'];

      final errors = body['errors'];
      if (errors is List && errors.isNotEmpty) return errors.first.toString();
      if (errors is Map && errors.isNotEmpty) return errors.values.first.toString();
    }

    if (body is String && body.isNotEmpty && body.length < 200) return body;

    if (code == 400) return 'Bad request';
    if (code == 401) return 'Unauthorized access';
    if (code == 403) return 'Access forbidden';
    if (code == 404) return 'Not found';
    if (code == 405) return 'Method not allowed';
    if (code == 408) return 'Request timeout';
    if (code == 409) return 'Conflict occurred';
    if (code == 422) return 'Validation failed';
    if (code == 429) return 'Too many requests';
    if (code >= 500) return 'Server error. Please try again later';
    return 'Something went wrong ($code)';
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Get.theme.colorScheme.error,
      colorText: Get.theme.colorScheme.onError,
      duration: const Duration(seconds: 3),
      margin: const EdgeInsets.all(10),
      borderRadius: 8,
    );
  }
}