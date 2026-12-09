import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_template/features/notices/domain/entities/notice.dart';

class NoticeRepositoryException implements Exception {
  final String message;
  const NoticeRepositoryException(this.message);

  @override
  String toString() => 'NoticeRepositoryException: $message';
}

class NoticesDebugSettings {
  final bool failNextLoadOnce;
  final bool failNextSaveOnce;
  final bool simulateEmpty;
  final bool useFiveSecondDelay;

  const NoticesDebugSettings({
    this.failNextLoadOnce = false,
    this.failNextSaveOnce = false,
    this.simulateEmpty = false,
    this.useFiveSecondDelay = false,
  });

  NoticesDebugSettings copyWith({
    bool? failNextLoadOnce,
    bool? failNextSaveOnce,
    bool? simulateEmpty,
    bool? useFiveSecondDelay,
  }) {
    return NoticesDebugSettings(
      failNextLoadOnce: failNextLoadOnce ?? this.failNextLoadOnce,
      failNextSaveOnce: failNextSaveOnce ?? this.failNextSaveOnce,
      simulateEmpty: simulateEmpty ?? this.simulateEmpty,
      useFiveSecondDelay: useFiveSecondDelay ?? this.useFiveSecondDelay,
    );
  }
}

abstract class NoticesRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});
  Future<void> markAsRead(String id);
  Future<void> markAsUnread(String id);
  Future<int> markAllAsRead();
  Future<void> resetLocalState();
}

/// Overridden at app root so presentation never imports the data layer.
final noticesRepositoryProvider = Provider<NoticesRepository>((ref) {
  throw UnimplementedError('noticesRepositoryProvider must be overridden');
});

/// Overridden or listened to by the mock API to control deterministic failures.
final noticesDebugSettingsProvider =
    NotifierProvider<NoticesDebugSettingsNotifier, NoticesDebugSettings>(
      NoticesDebugSettingsNotifier.new,
    );

class NoticesDebugSettingsNotifier extends Notifier<NoticesDebugSettings> {
  @override
  NoticesDebugSettings build() => const NoticesDebugSettings();

  void setFailNextLoadOnce(bool value) {
    state = state.copyWith(failNextLoadOnce: value);
  }

  void setFailNextSaveOnce(bool value) {
    state = state.copyWith(failNextSaveOnce: value);
  }

  void setSimulateEmpty(bool value) {
    state = state.copyWith(simulateEmpty: value);
  }

  void setUseFiveSecondDelay(bool value) {
    state = state.copyWith(useFiveSecondDelay: value);
  }
}
