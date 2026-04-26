import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/dimension.dart';

class NavIconButton extends StatelessWidget {
  const NavIconButton({super.key, required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: context.colors.divider?.withAlpha(40),
          borderRadius: BorderRadius.circular(kRadius8),
          border: Border.all(color: context.colors.divider ?? Colors.grey.shade200),
        ),
        child: Icon(icon, size: 16, color: context.colors.textPrimary),
      ),
    );
  }
}