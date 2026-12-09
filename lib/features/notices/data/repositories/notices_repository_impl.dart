import 'package:dio/dio.dart';
import 'package:flutter_riverpod_template/features/notices/data/datasources/notices_mock_api.dart';
import 'package:flutter_riverpod_template/features/notices/data/models/notice_dto.dart';
import 'package:flutter_riverpod_template/features/notices/domain/entities/notice.dart';
import 'package:flutter_riverpod_template/features/notices/domain/repositories/notices_repository.dart';

class NoticesRepositoryImpl implements NoticesRepository {
  final NoticesMockApi _api;

  NoticesRepositoryImpl(this._api);

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final response = await _api.dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final dto = NoticesResponseDto.fromJson(response.data!);
      return dto.notices.map((e) => e.toDomain()).toList();
    } on DioException catch (e) {
      throw NoticeRepositoryException(e.message ?? 'Failed to load notices');
    } catch (e) {
      throw NoticeRepositoryException(e.toString());
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _api.dio.post<Map<String, dynamic>>('/notices/$id/read');
    } on DioException catch (e) {
      throw NoticeRepositoryException(e.message ?? 'Failed to mark as read');
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _api.dio.post<Map<String, dynamic>>('/notices/$id/unread');
    } on DioException catch (e) {
      throw NoticeRepositoryException(e.message ?? 'Failed to mark as unread');
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      final response = await _api.dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data?['updated'] as num?)?.toInt() ?? 0;
    } on DioException catch (e) {
      throw NoticeRepositoryException(
        e.message ?? 'Failed to mark all as read',
      );
    }
  }

  @override
  Future<void> resetLocalState() => _api.resetLocalOverrides();
}
