import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod_template/features/notices/domain/entities/notice.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/theme/notice_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticeCard extends StatelessWidget {
  final Notice notice;
  final bool isExpanded;
  final bool isPending;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;

  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isPending,
    required this.onTap,
    required this.onSwipeToggleRead,
  });

  IconData _categoryIcon(NoticeCategory category) {
    switch (category) {
      case NoticeCategory.exams:
        return Icons.campaign_rounded;
      case NoticeCategory.classes:
        return Icons.videocam_rounded;
      case NoticeCategory.general:
        return Icons.description_rounded;
    }
  }

  String _categoryLabel(NoticeCategory category) {
    switch (category) {
      case NoticeCategory.exams:
        return 'category_exams'.tr();
      case NoticeCategory.classes:
        return 'category_classes'.tr();
      case NoticeCategory.general:
        return 'category_general'.tr();
    }
  }

  Future<void> _openAttachment(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (launched) return;
    }
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('attachment_opened'.tr(args: [url])),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    final langCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final swipeLabel = isUnread
        ? 'swipe_mark_read'.tr()
        : 'swipe_mark_unread'.tr();
    final swipeIcon = isUnread
        ? Icons.mark_email_read_outlined
        : Icons.mark_email_unread_outlined;

    return Dismissible(
      key: ValueKey('swipe_${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        return false;
      },
      background: _SwipeBackground(
        alignment: Alignment.centerLeft,
        color: tokens.softTeal,
        foreground: tokens.primaryTeal,
        icon: swipeIcon,
        label: swipeLabel,
      ),
      secondaryBackground: _SwipeBackground(
        alignment: Alignment.centerRight,
        color: tokens.softTeal,
        foreground: tokens.primaryTeal,
        icon: swipeIcon,
        label: swipeLabel,
      ),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 220),
        opacity: isUnread ? 1.0 : 0.78,
        child: Material(
          color: isUnread ? tokens.cardUnreadSurface : tokens.cardReadSurface,
          borderRadius: BorderRadius.circular(tokens.radiusCard),
          child: InkWell(
            onTap: isPending ? null : onTap,
            borderRadius: BorderRadius.circular(tokens.radiusCard),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(tokens.radiusCard),
                border: Border.all(
                  color: isUnread
                      ? tokens.primaryTeal.withValues(alpha: 0.25)
                      : tokens.cardBorder,
                  width: isUnread ? 1.2 : 1.0,
                ),
              ),
              padding: EdgeInsets.all(tokens.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isUnread
                              ? tokens.softTeal
                              : tokens.readIconSurface,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          _categoryIcon(notice.category),
                          color: isUnread
                              ? tokens.primaryTeal
                              : tokens.mutedText,
                          size: 22,
                        ),
                      ),
                      SizedBox(width: tokens.spaceSm + 2),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.localizedTitle(langCode),
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: isUnread
                                        ? tokens.deepText
                                        : tokens.mutedText,
                                    fontWeight: isUnread
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    height: 1.25,
                                  ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${notice.publishedAt} · ${_categoryLabel(notice.category)}',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: tokens.mutedText),
                            ),
                          ],
                        ),
                      ),
                      if (isUnread) ...[
                        SizedBox(width: tokens.spaceSm),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: tokens.primaryTeal,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              'badge_new'.tr(),
                              style: Theme.of(context).textTheme.labelMedium
                                  ?.copyWith(
                                    color: tokens.primaryTeal,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            padding: EdgeInsets.only(top: tokens.spaceSm + 4),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(height: 1, color: tokens.cardBorder),
                                SizedBox(height: tokens.spaceSm + 2),
                                Text(
                                  notice.localizedBody(langCode),
                                  style: Theme.of(context).textTheme.bodyMedium
                                      ?.copyWith(
                                        color: tokens.deepText,
                                        height: 1.5,
                                      ),
                                ),
                                if (notice.hasAttachment) ...[
                                  SizedBox(height: tokens.spaceSm + 2),
                                  ActionChip(
                                    avatar: Icon(
                                      Icons.attach_file_rounded,
                                      size: 16,
                                      color: tokens.primaryTeal,
                                    ),
                                    label: Text(
                                      notice.localizedAttachmentLabel(
                                            langCode,
                                          ) ??
                                          notice.attachmentUrl!,
                                      style: TextStyle(
                                        color: tokens.primaryTeal,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    backgroundColor: tokens.softTeal,
                                    side: BorderSide(
                                      color: tokens.primaryTeal.withValues(
                                        alpha: 0.25,
                                      ),
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        tokens.radiusChip,
                                      ),
                                    ),
                                    onPressed: () => _openAttachment(
                                      context,
                                      notice.attachmentUrl!,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  final Alignment alignment;
  final Color color;
  final Color foreground;
  final IconData icon;
  final String label;

  const _SwipeBackground({
    required this.alignment,
    required this.color,
    required this.foreground,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: tokens.spaceMd),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(tokens.radiusCard),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: foreground, size: 20),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: foreground, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
