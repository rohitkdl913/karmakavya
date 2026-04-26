import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';

class AvatarPicker extends StatelessWidget {
  const AvatarPicker({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 88,
            height: 88,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: context.colors.divider?.withAlpha(60),
              border: Border.all(
                color: context.colors.divider ?? Colors.grey.shade200,
                width: 2,
              ),
            ),
            child: Icon(
              Icons.person_outline_rounded,
              size: 44,
              color: context.colors.textSecondary,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: context.colors.brandColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.colors.background ?? Colors.white,
                  width: 2,
                ),
              ),
              child: Icon(Icons.add_rounded, size: 14, color: context.colors.buttonText),
            ),
          ),
        ],
      ),
    );
  }
}