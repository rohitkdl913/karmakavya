import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/features/home/presentation/model/home_models.dart';

class FestivalsCard extends StatelessWidget {
  const FestivalsCard({super.key, required this.festivals});

  final List<FestivalData> festivals;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colors.divider ?? Colors.grey.shade300),
      ),
      child: Column(
        children: [
          _Header(),
          ...festivals.asMap().entries.map((e) => _FestivalRow(data: e.value, isLast: e.key == festivals.length - 1)),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.divider?.withAlpha(30),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(7)),
      ),
      child: Row(
        children: [
          SizedBox(width: 60, child: Text('DATE', style: context.textStyles.overline?.copyWith(color: context.colors.textSecondary))),
          Expanded(child: Text('FESTIVAL', style: context.textStyles.overline?.copyWith(color: context.colors.textSecondary))),
          Text('TYPE', style: context.textStyles.overline?.copyWith(color: context.colors.textSecondary)),
        ],
      ),
    );
  }
}

class _FestivalRow extends StatelessWidget {
  const _FestivalRow({required this.data, required this.isLast});
  final FestivalData data;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Row(
            children: [
              SizedBox(width: 60, child: Text(data.date, style: context.textStyles.labelSmall?.copyWith(color: context.colors.brandColor, fontWeight: FontWeight.w600))),
              Expanded(child: Text(data.name, style: context.textStyles.bodySmall?.copyWith(color: context.colors.textPrimary, fontWeight: FontWeight.w500))),
              Text(data.type, style: context.textStyles.bodySmall?.copyWith(color: context.colors.textSecondary)),
            ],
          ),
        ),
        if (!isLast) Divider(height: 1, color: context.colors.divider, indent: 14, endIndent: 14),
      ],
    );
  }
}