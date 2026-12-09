import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod_template/features/notices/domain/repositories/notices_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

typedef JsonAssetLoader = Future<String> Function(String path);
typedef ConnectivityChecker = Future<bool> Function();

class NoticesMockApi {
  static const String _assetPath = 'assets/data/notices.json';
  static const String _prefsKey = 'notices_read_overrides_v1';

  final Dio dio;
  final NoticesDebugSettings Function() _readDebugSettings;
  final void Function() _consumeLoadFailure;
  final void Function() _consumeSaveFailure;
  final JsonAssetLoader _assetLoader;
  final Future<SharedPreferences> Function() _prefsProvider;
  final ConnectivityChecker _isOnline;

  List<Map<String, dynamic>>? _cachedBaseNotices;

  NoticesMockApi({
    required NoticesDebugSettings Function() readDebugSettings,
    required void Function() consumeLoadFailure,
    required void Function() consumeSaveFailure,
    JsonAssetLoader? assetLoader,
    Future<SharedPreferences> Function()? prefsProvider,
    ConnectivityChecker? connectivityChecker,
    Dio? dioInstance,
  }) : _readDebugSettings = readDebugSettings,
       _consumeLoadFailure = consumeLoadFailure,
       _consumeSaveFailure = consumeSaveFailure,
       _assetLoader = assetLoader ?? rootBundle.loadString,
       _prefsProvider = prefsProvider ?? SharedPreferences.getInstance,
       _isOnline = connectivityChecker ?? _defaultConnectivityCheck,
       dio =
           dioInstance ??
           Dio(BaseOptions(baseUrl: 'https://mock.notice101.local')) {
    dio.interceptors.add(_MockNoticesInterceptor(this));
  }

  static Future<bool> _defaultConnectivityCheck() async {
    final results = await Connectivity().checkConnectivity();
    return results.any((r) => r != ConnectivityResult.none);
  }

  Future<List<Map<String, dynamic>>> _loadNoticesWithOverrides() async {
    if (_cachedBaseNotices == null) {
      final raw = await _assetLoader(_assetPath);
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final list = (decoded['notices'] as List<dynamic>)
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      _cachedBaseNotices = list;
    }

    final prefs = await _prefsProvider();
    final overridesRaw = prefs.getString(_prefsKey);
    final Map<String, bool> overrides = {};
    if (overridesRaw != null && overridesRaw.isNotEmpty) {
      final decoded = jsonDecode(overridesRaw) as Map<String, dynamic>;
      for (final entry in decoded.entries) {
        overrides[entry.key] = entry.value == true;
      }
    }

    return _cachedBaseNotices!.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String;
      if (overrides.containsKey(id)) {
        copy['is_read'] = overrides[id];
      }
      return copy;
    }).toList();
  }

  Future<void> _saveOverride(String id, bool isRead) async {
    final prefs = await _prefsProvider();
    final overridesRaw = prefs.getString(_prefsKey);
    final Map<String, bool> overrides = {};
    if (overridesRaw != null && overridesRaw.isNotEmpty) {
      final decoded = jsonDecode(overridesRaw) as Map<String, dynamic>;
      for (final entry in decoded.entries) {
        overrides[entry.key] = entry.value == true;
      }
    }
    overrides[id] = isRead;
    await prefs.setString(_prefsKey, jsonEncode(overrides));
  }

  Future<void> _saveAllOverrides(List<String> ids, bool isRead) async {
    final prefs = await _prefsProvider();
    final overridesRaw = prefs.getString(_prefsKey);
    final Map<String, bool> overrides = {};
    if (overridesRaw != null && overridesRaw.isNotEmpty) {
      final decoded = jsonDecode(overridesRaw) as Map<String, dynamic>;
      for (final entry in decoded.entries) {
        overrides[entry.key] = entry.value == true;
      }
    }
    for (final id in ids) {
      overrides[id] = isRead;
    }
    await prefs.setString(_prefsKey, jsonEncode(overrides));
  }

  Future<void> resetLocalOverrides() async {
    final prefs = await _prefsProvider();
    await prefs.remove(_prefsKey);
  }

  Future<Response<dynamic>> _handleRequest(RequestOptions options) async {
    final debug = _readDebugSettings();
    final delay = debug.useFiveSecondDelay
        ? const Duration(seconds: 5)
        : const Duration(milliseconds: 500);
    await Future<void>.delayed(delay);

    final path = options.path;

    if (options.method == 'GET' && path == '/notices') {
      if (debug.failNextLoadOnce || !await _isOnline()) {
        if (debug.failNextLoadOnce) {
          _consumeLoadFailure();
        }
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          message: 'No internet connection or simulated load failure',
        );
      }

      if (debug.simulateEmpty) {
        return Response<dynamic>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'server_time': DateTime.now().toUtc().toIso8601String(),
            'notices': <Map<String, dynamic>>[],
          },
        );
      }

      var notices = await _loadNoticesWithOverrides();
      if (options.queryParameters['filter'] == 'unread') {
        notices = notices.where((n) => n['is_read'] == false).toList();
      }

      return Response<dynamic>(
        requestOptions: options,
        statusCode: 200,
        data: {
          'server_time': DateTime.now().toUtc().toIso8601String(),
          'notices': notices,
        },
      );
    }

    if (options.method == 'POST' && path == '/notices/read-all') {
      if (debug.failNextSaveOnce) {
        _consumeSaveFailure();
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: options,
            statusCode: 500,
            data: {'error': 'Simulated save failure'},
          ),
          message: 'Simulated mark-all-read failure',
        );
      }

      final notices = await _loadNoticesWithOverrides();
      final unreadIds = notices
          .where((n) => n['is_read'] == false)
          .map((n) => n['id'] as String)
          .toList();
      await _saveAllOverrides(unreadIds, true);

      return Response<dynamic>(
        requestOptions: options,
        statusCode: 200,
        data: {'updated': unreadIds.length},
      );
    }

    final singleReadMatch = RegExp(
      r'^/notices/([^/]+)/(read|unread)$',
    ).firstMatch(path);
    if (options.method == 'POST' && singleReadMatch != null) {
      if (debug.failNextSaveOnce) {
        _consumeSaveFailure();
        throw DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: options,
            statusCode: 500,
            data: {'error': 'Simulated save failure'},
          ),
          message: 'Simulated save failure',
        );
      }

      final id = singleReadMatch.group(1)!;
      final isRead = singleReadMatch.group(2) == 'read';
      await _saveOverride(id, isRead);

      return Response<dynamic>(
        requestOptions: options,
        statusCode: 200,
        data: {'id': id, 'is_read': isRead},
      );
    }

    throw DioException(
      requestOptions: options,
      type: DioExceptionType.badResponse,
      response: Response<dynamic>(requestOptions: options, statusCode: 404),
      message: 'Mock endpoint not found: ${options.method} $path',
    );
  }
}

class _MockNoticesInterceptor extends Interceptor {
  final NoticesMockApi _api;

  _MockNoticesInterceptor(this._api);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final response = await _api._handleRequest(options);
      handler.resolve(response);
    } on DioException catch (e) {
      handler.reject(e);
    } catch (e) {
      handler.reject(
        DioException(requestOptions: options, error: e, message: e.toString()),
      );
    }
  }
}
