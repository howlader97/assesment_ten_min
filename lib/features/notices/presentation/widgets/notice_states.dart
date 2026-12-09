import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/theme/notice_theme.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NoticesLoadingSkeleton extends StatelessWidget {
  const NoticesLoadingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    return Skeletonizer(
      enabled: true,
      child: ListView.separated(
        padding: EdgeInsets.fromLTRB(
          tokens.spaceMd,
          tokens.spaceSm,
          tokens.spaceMd,
          tokens.spaceLg,
        ),
        itemCount: 5,
        separatorBuilder: (_, _) => SizedBox(height: tokens.spaceSm),
        itemBuilder: (_, _) => Container(
          padding: EdgeInsets.all(tokens.spaceMd),
          decoration: BoxDecoration(
            color: tokens.cardUnreadSurface,
            borderRadius: BorderRadius.circular(tokens.radiusCard),
            border: Border.all(color: tokens.cardBorder),
          ),
          child: Row(
            children: [
              Bone.square(size: 44, borderRadius: BorderRadius.circular(12)),
              SizedBox(width: tokens.spaceSm + 2),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Bone.text(words: 3),
                    SizedBox(height: 8),
                    Bone.text(words: 2, fontSize: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NoticesEmptyView extends StatelessWidget {
  final bool isUnreadFilter;

  const NoticesEmptyView({super.key, required this.isUnreadFilter});

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(tokens.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: tokens.softTeal,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUnreadFilter
                    ? Icons.check_circle_outline_rounded
                    : Icons.campaign_rounded,
                size: 38,
                color: tokens.primaryTeal,
              ),
            ),
            SizedBox(height: tokens.spaceMd),
            Text(
              isUnreadFilter ? 'empty_unread_title'.tr() : 'empty_title'.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: tokens.deepText,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: tokens.spaceXs),
            Text(
              isUnreadFilter
                  ? 'empty_unread_subtitle'.tr()
                  : 'empty_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: tokens.mutedText),
            ),
          ],
        ),
      ),
    );
  }
}

class NoticesErrorView extends StatelessWidget {
  final VoidCallback onRetry;

  const NoticesErrorView({super.key, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTheme;
    return Center(
      child: Padding(
        padding: EdgeInsets.all(tokens.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: tokens.softError,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 38,
                color: tokens.errorCoral,
              ),
            ),
            SizedBox(height: tokens.spaceMd),
            Text(
              'error_title'.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: tokens.deepText,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: tokens.spaceXs),
            Text(
              'error_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: tokens.mutedText),
            ),
            SizedBox(height: tokens.spaceMd),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: tokens.primaryTeal,
                foregroundColor: Colors.white,
                shape: const StadiumBorder(),
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 12,
                ),
              ),
              child: Text(
                'retry'.tr(),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
