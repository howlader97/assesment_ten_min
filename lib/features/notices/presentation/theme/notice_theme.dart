import 'package:flutter/material.dart';

@immutable
class NoticeThemeTokens extends ThemeExtension<NoticeThemeTokens> {
  final Color primaryTeal;
  final Color softTeal;
  final Color deepText;
  final Color mutedText;
  final Color errorCoral;
  final Color softError;
  final Color cardUnreadSurface;
  final Color cardReadSurface;
  final Color cardBorder;
  final Color readIconSurface;
  final Color snackbarSurface;
  final Color snackbarAction;
  final double spaceXs;
  final double spaceSm;
  final double spaceMd;
  final double spaceLg;
  final double radiusCard;
  final double radiusChip;

  const NoticeThemeTokens({
    required this.primaryTeal,
    required this.softTeal,
    required this.deepText,
    required this.mutedText,
    required this.errorCoral,
    required this.softError,
    required this.cardUnreadSurface,
    required this.cardReadSurface,
    required this.cardBorder,
    required this.readIconSurface,
    required this.snackbarSurface,
    required this.snackbarAction,
    this.spaceXs = 6,
    this.spaceSm = 10,
    this.spaceMd = 16,
    this.spaceLg = 24,
    this.radiusCard = 16,
    this.radiusChip = 20,
  });

  static const light = NoticeThemeTokens(
    primaryTeal: Color(0xFF0891B2),
    softTeal: Color(0xFFE6F6FA),
    deepText: Color(0xFF0F2530),
    mutedText: Color(0xFF64748B),
    errorCoral: Color(0xFFE5484D),
    softError: Color(0xFFFCECEC),
    cardUnreadSurface: Color(0xFFFFFFFF),
    cardReadSurface: Color(0xFFF8FAFC),
    cardBorder: Color(0xFFE2E8F0),
    readIconSurface: Color(0xFFF1F5F9),
    snackbarSurface: Color(0xFF0F2530),
    snackbarAction: Color(0xFFFBBF24),
  );

  static const dark = NoticeThemeTokens(
    primaryTeal: Color(0xFF22D3EE),
    softTeal: Color(0xFF133844),
    deepText: Color(0xFFF1F5F9),
    mutedText: Color(0xFF94A3B8),
    errorCoral: Color(0xFFF87171),
    softError: Color(0xFF3B1D20),
    cardUnreadSurface: Color(0xFF15222B),
    cardReadSurface: Color(0xFF101920),
    cardBorder: Color(0xFF243440),
    readIconSurface: Color(0xFF1C2B36),
    snackbarSurface: Color(0xFF1E293B),
    snackbarAction: Color(0xFFFBBF24),
  );

  @override
  NoticeThemeTokens copyWith({
    Color? primaryTeal,
    Color? softTeal,
    Color? deepText,
    Color? mutedText,
    Color? errorCoral,
    Color? softError,
    Color? cardUnreadSurface,
    Color? cardReadSurface,
    Color? cardBorder,
    Color? readIconSurface,
    Color? snackbarSurface,
    Color? snackbarAction,
  }) {
    return NoticeThemeTokens(
      primaryTeal: primaryTeal ?? this.primaryTeal,
      softTeal: softTeal ?? this.softTeal,
      deepText: deepText ?? this.deepText,
      mutedText: mutedText ?? this.mutedText,
      errorCoral: errorCoral ?? this.errorCoral,
      softError: softError ?? this.softError,
      cardUnreadSurface: cardUnreadSurface ?? this.cardUnreadSurface,
      cardReadSurface: cardReadSurface ?? this.cardReadSurface,
      cardBorder: cardBorder ?? this.cardBorder,
      readIconSurface: readIconSurface ?? this.readIconSurface,
      snackbarSurface: snackbarSurface ?? this.snackbarSurface,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  NoticeThemeTokens lerp(ThemeExtension<NoticeThemeTokens>? other, double t) {
    if (other is! NoticeThemeTokens) return this;
    return NoticeThemeTokens(
      primaryTeal: Color.lerp(primaryTeal, other.primaryTeal, t)!,
      softTeal: Color.lerp(softTeal, other.softTeal, t)!,
      deepText: Color.lerp(deepText, other.deepText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      errorCoral: Color.lerp(errorCoral, other.errorCoral, t)!,
      softError: Color.lerp(softError, other.softError, t)!,
      cardUnreadSurface: Color.lerp(
        cardUnreadSurface,
        other.cardUnreadSurface,
        t,
      )!,
      cardReadSurface: Color.lerp(cardReadSurface, other.cardReadSurface, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      readIconSurface: Color.lerp(readIconSurface, other.readIconSurface, t)!,
      snackbarSurface: Color.lerp(snackbarSurface, other.snackbarSurface, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }
}

extension NoticeThemeContext on BuildContext {
  NoticeThemeTokens get noticeTheme =>
      Theme.of(this).extension<NoticeThemeTokens>() ?? NoticeThemeTokens.light;
}
