import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';

class PanchangaScreen extends StatelessWidget {
  const PanchangaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            _AppBar(),
            Expanded(
              child: Center(
                child: Text(
                  'Coming soon',
                  style: context.textStyles.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        kPadding16,
        kPadding12,
        kPadding16,
        kPadding12,
      ),
      child: Row(
        children: [
          Text(
            'Panchanga',
            style: context.textStyles.labelLarge?.copyWith(
              color: context.colors.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          Icon(
            Icons.notifications_outlined,
            size: 22,
            color: context.colors.textSecondary,
          ),
          const SizedBox(width: kPadding12),
          CircleAvatar(
            radius: 16,
            backgroundColor: context.colors.divider?.withAlpha(60),
            child: Icon(
              Icons.person_outline_rounded,
              size: 18,
              color: context.colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
