import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod_template/features/notices/data/datasources/notices_mock_api.dart';
import 'package:flutter_riverpod_template/features/notices/data/repositories/notices_repository_impl.dart';
import 'package:flutter_riverpod_template/features/notices/domain/entities/notice.dart';
import 'package:flutter_riverpod_template/features/notices/domain/repositories/notices_repository.dart';
import 'package:flutter_riverpod_template/features/notices/presentation/providers/notices_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _sampleNoticesJson = '''
{
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Tomorrow's Math class moves from 4 PM to 5 PM.",
      "body_bn": "আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false
    },
    {
      "id": "n_002",
      "category": "general",
      "title_en": "Holiday notice",
      "title_bn": "ছুটির বিজ্ঞপ্তি",
      "body_en": "Classes will be off on Monday for the national holiday.",
      "body_bn": "জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।",
      "published_at": "11:59:59",
      "is_read": true
    },
    {
      "id": "n_003",
      "category": "exams",
      "title_en": "Exam reminder",
      "title_bn": "পরীক্ষার অনুস্মারক",
      "body_en": "Model Test 2 starts tomorrow at 10 AM.",
      "body_bn": "মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে।",
      "published_at": "16:00:01",
      "is_read": false
    }
  ]
}
''';

ProviderContainer _createContainer() {
  final container = ProviderContainer(
    overrides: [
      noticesRepositoryProvider.overrideWith((ref) {
        final api = NoticesMockApi(
          readDebugSettings: () => ref.read(noticesDebugSettingsProvider),
          consumeLoadFailure: () => ref
              .read(noticesDebugSettingsProvider.notifier)
              .setFailNextLoadOnce(false),
          consumeSaveFailure: () => ref
              .read(noticesDebugSettingsProvider.notifier)
              .setFailNextSaveOnce(false),
          assetLoader: (_) async => _sampleNoticesJson,
          connectivityChecker: () async => true,
        );
        return NoticesRepositoryImpl(api);
      }),
    ],
  );
  container.listen(noticesControllerProvider, (_, _) {});
  return container;
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('loads notices and filters by unread and category', () async {
    final container = _createContainer();
    addTearDown(container.dispose);

    final initial = await container.read(noticesControllerProvider.future);
    expect(initial.notices.length, 3);
    expect(initial.unreadCount, 2);

    final notifier = container.read(noticesControllerProvider.notifier);
    notifier.setFilter(NoticeFilter.unread);
    expect(
      container.read(noticesControllerProvider).value!.filteredNotices.length,
      2,
    );

    notifier.setFilter(NoticeFilter.exams);
    final examNotices = container
        .read(noticesControllerProvider)
        .value!
        .filteredNotices;
    expect(examNotices.length, 1);
    expect(examNotices.first.id, 'n_003');
  });

  test(
    'tapping unread notice expands in place, marks read optimistically, and persists',
    () async {
      final container = _createContainer();
      addTearDown(container.dispose);

      final initial = await container.read(noticesControllerProvider.future);
      final unread = initial.notices.firstWhere((n) => n.id == 'n_001');

      final notifier = container.read(noticesControllerProvider.notifier);
      await notifier.onNoticeTap(unread);

      final updated = container.read(noticesControllerProvider).value!;
      expect(updated.expandedIds.contains('n_001'), isTrue);
      expect(updated.notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
      expect(updated.unreadCount, 1);

      // Simulate app restart with a fresh container reading from SharedPreferences.
      final restarted = _createContainer();
      addTearDown(restarted.dispose);
      final reloaded = await restarted.read(noticesControllerProvider.future);
      expect(
        reloaded.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );
      expect(reloaded.unreadCount, 1);
    },
  );

  test(
    'failed save rolls back to unread and emits markReadFailed feedback',
    () async {
      final container = _createContainer();
      addTearDown(container.dispose);

      final initial = await container.read(noticesControllerProvider.future);
      final unread = initial.notices.firstWhere((n) => n.id == 'n_001');

      container
          .read(noticesDebugSettingsProvider.notifier)
          .setFailNextSaveOnce(true);

      await container
          .read(noticesControllerProvider.notifier)
          .onNoticeTap(unread);

      final rolledBack = container.read(noticesControllerProvider).value!;
      expect(
        rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
        isFalse,
      );
      expect(rolledBack.unreadCount, 2);
      expect(
        rolledBack.feedback,
        const NoticeFeedback.markReadFailed(noticeId: 'n_001'),
      );
      // Failure switch is consumed once.
      expect(
        container.read(noticesDebugSettingsProvider).failNextSaveOnce,
        isFalse,
      );
    },
  );

  test('markAllAsRead rolls back on failure and succeeds on retry', () async {
    final container = _createContainer();
    addTearDown(container.dispose);

    await container.read(noticesControllerProvider.future);

    container
        .read(noticesDebugSettingsProvider.notifier)
        .setFailNextSaveOnce(true);
    await container.read(noticesControllerProvider.notifier).markAllAsRead();

    final afterFail = container.read(noticesControllerProvider).value!;
    expect(afterFail.unreadCount, 2);
    expect(afterFail.feedback, const NoticeFeedback.markAllFailed());

    await container.read(noticesControllerProvider.notifier).markAllAsRead();
    final afterRetry = container.read(noticesControllerProvider).value!;
    expect(afterRetry.unreadCount, 0);
    expect(afterRetry.feedback, const NoticeFeedback.markedAllSuccess());
  });
}
