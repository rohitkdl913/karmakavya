import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/home/presentation/model/home_models.dart';

class RashifalCard extends StatelessWidget {
  const RashifalCard({super.key, required this.data});

  final RashifalData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.colors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colors.divider ?? Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: context.colors.brandColor?.withAlpha(20),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  data.signDevanagari,
                  style: context.textStyles.labelSmall?.copyWith(
                    color: context.colors.brandColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: kPadding8),
              Text(
                data.sign,
                style: context.textStyles.bodySmall?.copyWith(color: context.colors.textSecondary),
              ),
            ],
          ),
          const SizedBox(height: kPadding8),
          Text(
            data.prediction,
            style: context.textStyles.bodyMedium?.copyWith(color: context.colors.textPrimary, height: 1.5),
          ),
        ],
      ),
    );
  }
}