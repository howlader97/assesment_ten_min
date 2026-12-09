import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_template/features/notices/domain/repositories/notices_repository.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/providers/notices_controller.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/theme/notice_theme.dart';
import 'package:flutter_riverpod_template/utils/app_theme.dart';

class NoticesDebugSheet extends ConsumerWidget {
  const NoticesDebugSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = context.noticeTheme;
    final debugSettings = ref.watch(noticesDebugSettingsProvider);
    final debugNotifier = ref.read(noticesDebugSettingsProvider.notifier);
    final themeMode = ref.watch(themeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final isBangla = context.locale.languageCode == 'bn';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          tokens.spaceMd,
          tokens.spaceSm,
          tokens.spaceMd,
          tokens.spaceMd,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: EdgeInsets.only(bottom: tokens.spaceSm),
                  decoration: BoxDecoration(
                    color: tokens.cardBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                'debug_title'.tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: tokens.deepText,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: tokens.spaceXs),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_fail_next_load'.tr()),
                value: debugSettings.failNextLoadOnce,
                activeTrackColor: tokens.primaryTeal,
                onChanged: debugNotifier.setFailNextLoadOnce,
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_fail_next_save'.tr()),
                value: debugSettings.failNextSaveOnce,
                activeTrackColor: tokens.primaryTeal,
                onChanged: debugNotifier.setFailNextSaveOnce,
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_empty_mode'.tr()),
                value: debugSettings.simulateEmpty,
                activeTrackColor: tokens.primaryTeal,
                onChanged: (value) {
                  debugNotifier.setSimulateEmpty(value);
                  ref.read(noticesControllerProvider.notifier).reload();
                },
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_delay_5s'.tr()),
                value: debugSettings.useFiveSecondDelay,
                activeTrackColor: tokens.primaryTeal,
                onChanged: debugNotifier.setUseFiveSecondDelay,
              ),
              const Divider(),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_theme'.tr()),
                value: isDark,
                activeTrackColor: tokens.primaryTeal,
                onChanged: (_) =>
                    ref.read(themeProvider.notifier).toggleTheme(),
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_language'.tr()),
                value: isBangla,
                activeTrackColor: tokens.primaryTeal,
                onChanged: (value) async {
                  await context.setLocale(
                    value ? const Locale('bn') : const Locale('en'),
                  );
                },
              ),
              SizedBox(height: tokens.spaceSm),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () async {
                    Navigator.of(context).pop();
                    await ref
                        .read(noticesControllerProvider.notifier)
                        .resetLocalState();
                  },
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: Text('debug_reset_local'.tr()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
