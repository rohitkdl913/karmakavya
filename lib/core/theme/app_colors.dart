import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brandColor,
    required this.danger,
    required this.cardColor,
    required this.background,
    required this.surface,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.success,
    required this.warning,
    required this.info,
    required this.divider,
    required this.shadow,
    required this.inputFill,
    required this.inputBorder,
    required this.buttonText,
    required this.iconPrimary,
    required this.iconSecondary,
    required this.overlay,
    required this.shimmerBase,
    required this.shimmerHighlight,
  });

  final Color? brandColor;
  final Color? danger;
  final Color? cardColor;
  final Color? background;
  final Color? surface;
  final Color? textPrimary;
  final Color? textSecondary;
  final Color? textHint;
  final Color? success;
  final Color? warning;
  final Color? info;
  final Color? divider;
  final Color? shadow;
  final Color? inputFill;
  final Color? inputBorder;
  final Color? buttonText;
  final Color? iconPrimary;
  final Color? iconSecondary;
  final Color? overlay;
  final Color? shimmerBase;
  final Color? shimmerHighlight;

  static const AppColors ivory = AppColors(
    brandColor: Color(0xFFE0AA3E),

    danger: Color(0xFFE63946),

    cardColor: Color(0xFFFFFFFF),
    background: Color(0xFFFFF8F0),
    surface: Color(0xFFFFFFFF),

    textPrimary: Color(0xFF1F2937),
    textSecondary: Color(0xFF6B7280),
    textHint: Color(0xFF9CA3AF),

    success: Color(0xFF2A9D8F),
    warning: Color(0xFFF4A261),
    info: Color(0xFF3A86FF),

    divider: Color(0xFFEAE2D6),
    shadow: Color(0x14000000),

    inputFill: Color(0xFFF7F1E8),
    inputBorder: Color(0xFFE5D8C3),

    buttonText: Color(0xFF000000),

    iconPrimary: Color(0xFF1F2937),
    iconSecondary: Color(0xFF6B7280),

    overlay: Color(0x66000000),

    shimmerBase: Color(0xFFEAE2D6),
    shimmerHighlight: Color(0xFFFDF8F2),
  );

  static const AppColors midnight = AppColors(
    brandColor: Color(0xFFE0AA3E),

    danger: Color(0xFFEF4444),

    cardColor: Color(0xFF1A1A1D),
    background: Color(0xFF0D0D0F),
    surface: Color(0xFF1A1A1D),

    textPrimary: Color(0xFFF5F5F5),
    textSecondary: Color(0xFFB3B3B3),
    textHint: Color(0xFF7A7A7A),

    success: Color(0xFF4ADE80),
    warning: Color(0xFFFBBF24),
    info: Color(0xFF60A5FA),

    divider: Color(0xFF2A2A2E),
    shadow: Color(0x66000000),

    inputFill: Color(0xFF2A2A2E),
    inputBorder: Color(0xFF3A3A3F),

    buttonText: Color(0xFF000000),

    iconPrimary: Color(0xFFF5F5F5),
    iconSecondary: Color(0xFF9CA3AF),

    overlay: Color(0x99000000),

    shimmerBase: Color(0xFF2A2A2E),
    shimmerHighlight: Color(0xFF3A3A3F),
  );

  static const AppColors sandalwood = AppColors(
    brandColor: Color(0xFFE0AA3E),

    danger: Color(0xFFB23A48),

    cardColor: Color(0xFFF4ECE3),
    background: Color(0xFFFAF6F0),
    surface: Color(0xFFFFFFFF),

    textPrimary: Color(0xFF3B2D26),
    textSecondary: Color(0xFF7C5B4B),
    textHint: Color(0xFFA1887F),

    success: Color(0xFF6A994E),
    warning: Color(0xFFD4A373),
    info: Color(0xFF6C757D),

    divider: Color(0xFFE6DCD1),
    shadow: Color(0x1A3B2D26),

    inputFill: Color(0xFFF1E6D8),
    inputBorder: Color(0xFFD6C3B3),

    buttonText: Color(0xFF000000),

    iconPrimary: Color(0xFF3B2D26),
    iconSecondary: Color(0xFF7C5B4B),

    overlay: Color(0x803B2D26),

    shimmerBase: Color(0xFFEDE3D9),
    shimmerHighlight: Color(0xFFF8F3EE),
  );

  @override
  AppColors copyWith({
    Color? brandColor,
    Color? danger,
    Color? cardColor,
    Color? background,
    Color? surface,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? success,
    Color? warning,
    Color? info,
    Color? divider,
    Color? shadow,
    Color? inputFill,
    Color? inputBorder,
    Color? buttonText,
    Color? iconPrimary,
    Color? iconSecondary,
    Color? overlay,
    Color? shimmerBase,
    Color? shimmerHighlight,
  }) {
    return AppColors(
      brandColor: brandColor ?? this.brandColor,
      danger: danger ?? this.danger,
      cardColor: cardColor ?? this.cardColor,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      divider: divider ?? this.divider,
      shadow: shadow ?? this.shadow,
      inputFill: inputFill ?? this.inputFill,
      inputBorder: inputBorder ?? this.inputBorder,
      buttonText: buttonText ?? this.buttonText,
      iconPrimary: iconPrimary ?? this.iconPrimary,
      iconSecondary: iconSecondary ?? this.iconSecondary,
      overlay: overlay ?? this.overlay,
      shimmerBase: shimmerBase ?? this.shimmerBase,
      shimmerHighlight: shimmerHighlight ?? this.shimmerHighlight,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      brandColor: Color.lerp(brandColor, other.brandColor, t),
      danger: Color.lerp(danger, other.danger, t),
      cardColor: Color.lerp(cardColor, other.cardColor, t),
      background: Color.lerp(background, other.background, t),
      surface: Color.lerp(surface, other.surface, t),
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t),
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t),
      textHint: Color.lerp(textHint, other.textHint, t),
      success: Color.lerp(success, other.success, t),
      warning: Color.lerp(warning, other.warning, t),
      info: Color.lerp(info, other.info, t),
      divider: Color.lerp(divider, other.divider, t),
      shadow: Color.lerp(shadow, other.shadow, t),
      inputFill: Color.lerp(inputFill, other.inputFill, t),
      inputBorder: Color.lerp(inputBorder, other.inputBorder, t),
      buttonText: Color.lerp(buttonText, other.buttonText, t),
      iconPrimary: Color.lerp(iconPrimary, other.iconPrimary, t),
      iconSecondary: Color.lerp(iconSecondary, other.iconSecondary, t),
      overlay: Color.lerp(overlay, other.overlay, t),
      shimmerBase: Color.lerp(shimmerBase, other.shimmerBase, t),
      shimmerHighlight: Color.lerp(shimmerHighlight, other.shimmerHighlight, t),
    );
  }

  @override
  String toString() =>
      'AppColors('
      'brandColor: $brandColor, '
      'danger: $danger, '
      'cardColor: $cardColor, '
      'background: $background, '
      'surface: $surface, '
      'textPrimary: $textPrimary, '
      'textSecondary: $textSecondary, '
      'success: $success, '
      'warning: $warning, '
      'info: $info'
      ')';
}

extension AppColorsExtension on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.sandalwood;
}
