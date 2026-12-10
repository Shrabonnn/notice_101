import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;

/// Fake server inside Dio. Every request stops here and gets an answer
/// from assets/mock/notices.json, so nothing goes to the internet.
///
///   GET  /notices                 { server_time, notices: [...] }
///   GET  /notices?filter=unread   same shape, only unread
///   POST /notices/{id}/read       { id, is_read: true }
///   POST /notices/read-all        { updated: count }
class MockApiInterceptor extends Interceptor {
  MockApiInterceptor({
    this.loadDelay = const Duration(seconds: 5),
    this.saveDelay = const Duration(milliseconds: 600),
  });

  // Debug switch (brief): set to true and the next load / save fails once.
  static bool failNextLoad = false;
  static bool failNextSave = false;

  final Duration loadDelay;
  final Duration saveDelay;
  // Turned off in tests (no network there).
  static bool checkInternet = true;

  // In-memory "database". A read here shows up in the next GET.
  static List<Map<String, dynamic>>? _notices;

  // Debug: forget all reads, back to the JSON file.
  static void resetData() => _notices = null;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final isGet = options.method == 'GET';
    await Future<void>.delayed(isGet ? loadDelay : saveDelay);

    // Wi-Fi off -> error state (as the brief asks).
    if (checkInternet && !await _hasInternet()) {
      return handler.reject(
        DioException.connectionError(
          requestOptions: options,
          reason: 'No internet',
        ),
      );
    }

    if (isGet && failNextLoad) {
      failNextLoad = false;
      return handler.reject(_error(options, 503, 'Debug: load failed'));
    }
    if (!isGet && failNextSave) {
      failNextSave = false;
      return handler.reject(_error(options, 503, 'Debug: save failed'));
    }

    final notices = _notices ??= await _loadJson();
    final path = options.uri.path;

    if (isGet && path == '/notices') {
      final unreadOnly = options.queryParameters['filter'] == 'unread';
      final list = unreadOnly
          ? notices.where((n) => n['is_read'] == false).toList()
          : notices;
      return handler.resolve(
        _ok(options, {
          'server_time': DateTime.now().toIso8601String(),
          'notices': list.map(Map<String, dynamic>.of).toList(),
          //empty state
          //'notices': <Map<String, dynamic>>[],
        }),
      );
    }

    if (!isGet && path == '/notices/read-all') {
      var updated = 0;
      for (final n in notices) {
        if (n['is_read'] == false) {
          n['is_read'] = true;
          updated++;
        }
      }
      return handler.resolve(_ok(options, {'updated': updated}));
    }

    // /notices/{id}/read or /notices/{id}/unread (unread is for swipe).
    final match = RegExp(r'^/notices/([^/]+)/(read|unread)$').firstMatch(path);
    if (!isGet && match != null) {
      final id = match.group(1)!;
      final isRead = match.group(2) == 'read';
      final notice = notices.where((n) => n['id'] == id).firstOrNull;
      if (notice == null) {
        return handler.reject(_error(options, 404, 'Notice not found'));
      }
      notice['is_read'] = isRead;
      return handler.resolve(_ok(options, {'id': id, 'is_read': isRead}));
    }

    return handler.reject(_error(options, 404, 'Unknown route $path'));
  }

  Future<List<Map<String, dynamic>>> _loadJson() async {
    final raw = await rootBundle.loadString('assets/mock/notices.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return (json['notices'] as List).cast<Map<String, dynamic>>();
  }

  Future<bool> _hasInternet() async {
    if (kIsWeb) return true;
    try {
      final result = await InternetAddress.lookup(
        'example.com',
      ).timeout(const Duration(seconds: 3));
      return result.isNotEmpty;
    } on Exception {
      return false;
    }
  }

  Response<dynamic> _ok(RequestOptions o, Map<String, dynamic> data) =>
      Response(requestOptions: o, statusCode: 200, data: data);

  DioException _error(RequestOptions o, int code, String message) =>
      DioException.badResponse(
        statusCode: code,
        requestOptions: o,
        response: Response(
          requestOptions: o,
          statusCode: code,
          data: {'message': message},
        ),
      );
}
