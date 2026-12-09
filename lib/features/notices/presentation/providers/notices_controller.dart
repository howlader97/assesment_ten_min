import 'package:flutter_riverpod_template/features/notices/domain/entities/notice.dart';
import 'package:flutter_riverpod_template/features/notices/domain/repositories/notices_repository.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notices_controller.freezed.dart';
part 'notices_controller.g.dart';

@freezed
sealed class NoticeFeedback with _$NoticeFeedback {
  const factory NoticeFeedback.markReadFailed({required String noticeId}) =
      _MarkReadFailed;
  const factory NoticeFeedback.markUnreadFailed({required String noticeId}) =
      _MarkUnreadFailed;
  const factory NoticeFeedback.markAllFailed() = _MarkAllFailed;
  const factory NoticeFeedback.markedAllSuccess() = _MarkedAllSuccess;
  const factory NoticeFeedback.swipeToggled({
    required String noticeId,
    required bool newIsRead,
  }) = _SwipeToggled;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    @Default(<String>{}) Set<String> expandedIds,
    @Default(<String>{}) Set<String> pendingIds,
    @Default(false) bool isMarkingAll,
    NoticeFeedback? feedback,
  }) = _NoticesState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices {
    switch (selectedFilter) {
      case NoticeFilter.all:
        return notices;
      case NoticeFilter.unread:
        return notices.where((n) => !n.isRead).toList();
      case NoticeFilter.exams:
        return notices
            .where((n) => n.category == NoticeCategory.exams)
            .toList();
      case NoticeFilter.classes:
        return notices
            .where((n) => n.category == NoticeCategory.classes)
            .toList();
      case NoticeFilter.general:
        return notices
            .where((n) => n.category == NoticeCategory.general)
            .toList();
    }
  }
}

@riverpod
class NoticesController extends _$NoticesController {
  @override
  Future<NoticesState> build() async {
    final repository = ref.watch(noticesRepositoryProvider);
    final notices = await repository.fetchNotices();
    return NoticesState(notices: notices);
  }

  Future<void> reload({bool showLoading = true}) async {
    if (showLoading) {
      state = const AsyncLoading();
    }
    final repository = ref.read(noticesRepositoryProvider);
    state = await AsyncValue.guard(() async {
      final previous = state.asData?.value;
      final notices = await repository.fetchNotices();
      return NoticesState(
        notices: notices,
        selectedFilter: previous?.selectedFilter ?? NoticeFilter.all,
        expandedIds: previous?.expandedIds ?? const <String>{},
      );
    });
  }

  void setFilter(NoticeFilter filter) {
    final current = state.asData?.value;
    if (current == null) return;
    state = AsyncData(current.copyWith(selectedFilter: filter, feedback: null));
  }

  void clearFeedback() {
    final current = state.asData?.value;
    if (current == null || current.feedback == null) return;
    state = AsyncData(current.copyWith(feedback: null));
  }

  Future<void> onNoticeTap(Notice notice) async {
    final current = state.asData?.value;
    if (current == null) return;

    final nextExpanded = Set<String>.from(current.expandedIds);
    if (nextExpanded.contains(notice.id)) {
      nextExpanded.remove(notice.id);
    } else {
      nextExpanded.add(notice.id);
    }

    if (notice.isRead || current.pendingIds.contains(notice.id)) {
      state = AsyncData(
        current.copyWith(expandedIds: nextExpanded, feedback: null),
      );
      return;
    }

    await _optimisticSetRead(
      noticeId: notice.id,
      targetIsRead: true,
      expandedIds: nextExpanded,
      emitSwipeUndo: false,
    );
  }

  Future<void> retryMarkRead(String noticeId) async {
    await _optimisticSetRead(
      noticeId: noticeId,
      targetIsRead: true,
      emitSwipeUndo: false,
    );
  }

  Future<void> retryMarkUnread(String noticeId) async {
    await _optimisticSetRead(
      noticeId: noticeId,
      targetIsRead: false,
      emitSwipeUndo: false,
    );
  }

  Future<void> toggleReadBySwipe(Notice notice) async {
    final current = state.asData?.value;
    if (current == null || current.pendingIds.contains(notice.id)) return;

    await _optimisticSetRead(
      noticeId: notice.id,
      targetIsRead: !notice.isRead,
      emitSwipeUndo: true,
    );
  }

  Future<void> _optimisticSetRead({
    required String noticeId,
    required bool targetIsRead,
    Set<String>? expandedIds,
    required bool emitSwipeUndo,
  }) async {
    final current = state.asData?.value;
    if (current == null || current.pendingIds.contains(noticeId)) return;

    final previousNotices = current.notices;
    final optimisticNotices = previousNotices
        .map((n) => n.id == noticeId ? n.copyWith(isRead: targetIsRead) : n)
        .toList();
    final nextPending = Set<String>.from(current.pendingIds)..add(noticeId);

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        expandedIds: expandedIds ?? current.expandedIds,
        pendingIds: nextPending,
        feedback: null,
      ),
    );

    final repository = ref.read(noticesRepositoryProvider);
    try {
      if (targetIsRead) {
        await repository.markAsRead(noticeId);
      } else {
        await repository.markAsUnread(noticeId);
      }

      final latest = state.asData?.value;
      if (latest == null) return;
      final clearedPending = Set<String>.from(latest.pendingIds)
        ..remove(noticeId);
      state = AsyncData(
        latest.copyWith(
          pendingIds: clearedPending,
          feedback: emitSwipeUndo
              ? NoticeFeedback.swipeToggled(
                  noticeId: noticeId,
                  newIsRead: targetIsRead,
                )
              : null,
        ),
      );
    } catch (_) {
      final latest = state.asData?.value;
      if (latest == null) return;
      final rolledBack = latest.notices
          .map((n) => n.id == noticeId ? n.copyWith(isRead: !targetIsRead) : n)
          .toList();
      final clearedPending = Set<String>.from(latest.pendingIds)
        ..remove(noticeId);
      state = AsyncData(
        latest.copyWith(
          notices: rolledBack,
          pendingIds: clearedPending,
          feedback: targetIsRead
              ? NoticeFeedback.markReadFailed(noticeId: noticeId)
              : NoticeFeedback.markUnreadFailed(noticeId: noticeId),
        ),
      );
    }
  }

  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null || current.isMarkingAll || current.unreadCount == 0) {
      return;
    }

    final previousNotices = current.notices;
    final optimisticNotices = previousNotices
        .map((n) => n.copyWith(isRead: true))
        .toList();

    state = AsyncData(
      current.copyWith(
        notices: optimisticNotices,
        isMarkingAll: true,
        feedback: null,
      ),
    );

    final repository = ref.read(noticesRepositoryProvider);
    try {
      await repository.markAllAsRead();
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          isMarkingAll: false,
          feedback: const NoticeFeedback.markedAllSuccess(),
        ),
      );
    } catch (_) {
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData(
        latest.copyWith(
          notices: previousNotices,
          isMarkingAll: false,
          feedback: const NoticeFeedback.markAllFailed(),
        ),
      );
    }
  }

  Future<void> resetLocalState() async {
    final repository = ref.read(noticesRepositoryProvider);
    await repository.resetLocalState();
    await reload(showLoading: true);
  }
}
