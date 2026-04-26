import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';

enum ButtonVariant { primary, secondary }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,

    this.variant = ButtonVariant.primary,
    this.isLoading = false,
    this.isDisabled = false,

    this.width,
    this.height,

    this.padding,
    this.borderRadius,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
  });

  final String label;
  final VoidCallback? onPressed;

  final ButtonVariant variant;
  final bool isLoading;
  final bool isDisabled;

  final double? width;
  final double? height;

  final EdgeInsets? padding;
  final double? borderRadius;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;

  bool get _isEnabled => !isDisabled && !isLoading && onPressed != null;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isPrimary = variant == ButtonVariant.primary;

    final bg =
        backgroundColor ?? (isPrimary ? colors.brandColor : Colors.transparent);

    final txt =
        textColor ?? (isPrimary ? colors.buttonText : colors.brandColor);

    final border =
        borderColor ?? (isPrimary ? Colors.transparent : colors.brandColor);

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        color: _isEnabled ? bg : colors.divider,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 12.0),
          side: BorderSide(
            color: _isEnabled ? border! : Colors.transparent,
            width: 0,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(borderRadius ?? kRadius4),
          onTap: _isEnabled ? onPressed : null,
          child: Padding(
            padding:
                padding ??
                const EdgeInsets.symmetric(
                  horizontal: kPadding24,
                  vertical: kPadding12,
                ),
            child: Center(
              child: isLoading
                  ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: txt,
                      ),
                    )
                  : Text(
                      label,
                      style: context.textStyles.buttonLarge!.copyWith(
                        color: txt,
                        letterSpacing: 0.4,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
