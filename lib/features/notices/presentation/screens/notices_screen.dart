import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_template/features/notices/domain/entities/notice.dart';
import 'package:flutter_riverpod_template/features/notices/domain/repositories/notices_repository.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/providers/notices_controller.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/theme/notice_theme.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/widgets/notice_card.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/widgets/notice_states.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/widgets/notices_debug_sheet.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedback feedback,
  ) {
    final tokens = context.noticeTheme;
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    late final String message;
    String? actionLabel;
    VoidCallback? onAction;

    feedback.when(
      markReadFailed: (noticeId) {
        message = 'save_failed_single'.tr();
        actionLabel = 'retry_caps'.tr();
        onAction = () => ref
            .read(noticesControllerProvider.notifier)
            .retryMarkRead(noticeId);
      },
      markUnreadFailed: (noticeId) {
        message = 'save_failed_unread'.tr();
        actionLabel = 'retry_caps'.tr();
        onAction = () => ref
            .read(noticesControllerProvider.notifier)
            .retryMarkUnread(noticeId);
      },
      markAllFailed: () {
        message = 'save_failed_all'.tr();
        actionLabel = 'retry_caps'.tr();
        onAction = () =>
            ref.read(noticesControllerProvider.notifier).markAllAsRead();
      },
      markedAllSuccess: () {
        message = 'marked_all_read_success'.tr();
      },
      swipeToggled: (noticeId, newIsRead) {
        message = newIsRead ? 'marked_as_read'.tr() : 'marked_as_unread'.tr();
        actionLabel = 'undo_caps'.tr();
        onAction = () {
          final notifier = ref.read(noticesControllerProvider.notifier);
          if (newIsRead) {
            notifier.retryMarkUnread(noticeId);
          } else {
            notifier.retryMarkRead(noticeId);
          }
        };
      },
    );

    messenger.showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: tokens.snackbarSurface,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        action: actionLabel != null && onAction != null
            ? SnackBarAction(
                label: actionLabel!,
                textColor: tokens.snackbarAction,
                onPressed: onAction!,
              )
            : null,
      ),
    );

    ref.read(noticesControllerProvider.notifier).clearFeedback();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.noticeTheme;
    final asyncNotices = ref.watch(noticesControllerProvider);
    final debugSettings = ref.watch(noticesDebugSettingsProvider);

    ref.listen<AsyncValue<NoticesState>>(noticesControllerProvider, (
      previous,
      next,
    ) {
      final feedback = next.asData?.value.feedback;
      if (feedback != null && feedback != previous?.asData?.value.feedback) {
        _showFeedbackSnackBar(context, ref, feedback);
      }
    });

    final stateData = asyncNotices.asData?.value;
    final unreadCount = stateData?.unreadCount ?? 0;
    final hasArmedFailure =
        debugSettings.failNextLoadOnce || debugSettings.failNextSaveOnce;

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                tokens.spaceMd,
                tokens.spaceMd,
                tokens.spaceSm,
                tokens.spaceSm,
              ),
              child: Row(
                children: [
                  Text(
                    'notices_title'.tr(),
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: tokens.deepText,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (unreadCount > 0) ...[
                    SizedBox(width: tokens.spaceSm),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.softTeal,
                        borderRadius: BorderRadius.circular(tokens.radiusChip),
                      ),
                      child: Text(
                        'unread_count'.tr(args: ['$unreadCount']),
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: tokens.primaryTeal,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                  const Spacer(),
                  if (stateData != null)
                    TextButton(
                      onPressed: (unreadCount == 0 || stateData.isMarkingAll)
                          ? null
                          : () => ref
                                .read(noticesControllerProvider.notifier)
                                .markAllAsRead(),
                      style: TextButton.styleFrom(
                        foregroundColor: tokens.primaryTeal,
                        disabledForegroundColor: tokens.mutedText.withValues(
                          alpha: 0.45,
                        ),
                      ),
                      child: Text(
                        'mark_all_read'.tr(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  IconButton(
                    tooltip: 'debug_title'.tr(),
                    onPressed: () {
                      showModalBottomSheet<void>(
                        context: context,
                        showDragHandle: false,
                        isScrollControlled: true,
                        builder: (_) => const NoticesDebugSheet(),
                      );
                    },
                    icon: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Icon(Icons.tune_rounded, color: tokens.mutedText),
                        if (hasArmedFailure)
                          Positioned(
                            right: -2,
                            top: -2,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: tokens.errorCoral,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (stateData != null)
              Padding(
                padding: EdgeInsets.fromLTRB(
                  tokens.spaceMd,
                  0,
                  tokens.spaceMd,
                  tokens.spaceSm,
                ),
                child: _FilterChipsBar(
                  selectedFilter: stateData.selectedFilter,
                  unreadCount: unreadCount,
                  onSelected: (filter) => ref
                      .read(noticesControllerProvider.notifier)
                      .setFilter(filter),
                ),
              ),
            Expanded(
              child: asyncNotices.when(
                loading: () => const NoticesLoadingSkeleton(),
                error: (error, stackTrace) => NoticesErrorView(
                  onRetry: () => ref
                      .read(noticesControllerProvider.notifier)
                      .reload(showLoading: true),
                ),
                data: (data) {
                  final items = data.filteredNotices;
                  return RefreshIndicator(
                    color: tokens.primaryTeal,
                    onRefresh: () => ref
                        .read(noticesControllerProvider.notifier)
                        .reload(showLoading: false),
                    child: items.isEmpty
                        ? LayoutBuilder(
                            builder: (context, constraints) =>
                                SingleChildScrollView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minHeight: constraints.maxHeight,
                                    ),
                                    child: NoticesEmptyView(
                                      isUnreadFilter:
                                          data.selectedFilter ==
                                          NoticeFilter.unread,
                                    ),
                                  ),
                                ),
                          )
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(
                              tokens.spaceMd,
                              tokens.spaceXs,
                              tokens.spaceMd,
                              tokens.spaceLg,
                            ),
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                SizedBox(height: tokens.spaceSm),
                            itemBuilder: (context, index) {
                              final notice = items[index];
                              return NoticeCard(
                                notice: notice,
                                isExpanded: data.expandedIds.contains(
                                  notice.id,
                                ),
                                isPending: data.pendingIds.contains(notice.id),
                                onTap: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .onNoticeTap(notice),
                                onSwipeToggleRead: () => ref
                                    .read(noticesControllerProvider.notifier)
                                    .toggleReadBySwipe(notice),
                              );
                            },
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChipsBar extends StatelessWidget {
  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  const _FilterChipsBar({
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelected,
  });

  String _label(NoticeFilter filter) {
    switch (filter) {
      case NoticeFilter.all:
        return 'filter_all'.tr();
      case NoticeFilter.unread:
        return unreadCount > 0
            ? '${'filter_unread'.tr()} ($unreadCount)'
            : 'filter_unread'.tr();
      case NoticeFilter.exams:
        return 'filter_exams'.tr();
      case NoticeFilter.classes:
        return 'filter_classes'.tr();
      case NoticeFilter.general:
        return 'filter_general'.tr();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: NoticeFilter.values.map((filter) {
        final isSelected = filter == selectedFilter;
        return ChoiceChip(
          label: Text(_label(filter)),
          selected: isSelected,
          showCheckmark: false,
          onSelected: (_) => onSelected(filter),
          selectedColor: tokens.primaryTeal,
          backgroundColor: tokens.cardUnreadSurface,
          labelStyle: TextStyle(
            color: isSelected ? Colors.white : tokens.deepText,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
          side: BorderSide(
            color: isSelected ? tokens.primaryTeal : tokens.cardBorder,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(tokens.radiusChip),
          ),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        );
      }).toList(),
    );
  }
}
