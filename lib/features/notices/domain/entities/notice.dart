import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

enum NoticeCategory {
  exams,
  classes,
  general;

  static NoticeCategory fromString(String value) {
    switch (value.toLowerCase()) {
      case 'exams':
        return NoticeCategory.exams;
      case 'classes':
        return NoticeCategory.classes;
      default:
        return NoticeCategory.general;
    }
  }
}

enum NoticeFilter { all, unread, exams, classes, general }

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  String localizedTitle(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String localizedBody(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  String? localizedAttachmentLabel(String languageCode) =>
      languageCode == 'bn' ? attachmentLabelBn : attachmentLabelEn;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;
}
