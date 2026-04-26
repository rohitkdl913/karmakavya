import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/home/presentation/model/home_models.dart';

class PanchangaCard extends StatelessWidget {
  const PanchangaCard({super.key, required this.data});

  final PanchangaData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(kPadding16),
      decoration: BoxDecoration(
        color: context.colors.brandColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Header(data: data),
          const SizedBox(height: kPadding8),
          Container(height: 1, color: Colors.white.withAlpha(30)),
          const SizedBox(height: kPadding8),
          Text(
            '${data.day} · ${data.rtu} · ${data.season}',
            style: context.textStyles.bodySmall?.copyWith(color: context.colors.buttonText?.withAlpha(180)),
          ),
          const SizedBox(height: kPadding8),
          Text(
            data.tithi,
            style: context.textStyles.labelMedium?.copyWith(color: context.colors.buttonText, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: kPadding8),
          Row(
            children: [
              _TimeItem(label: 'Sunrise', value: data.sunrise),
              const SizedBox(width: kPadding16),
              _TimeItem(label: 'Sunset', value: data.sunset),
              const Spacer(),
              _TimeItem(label: 'Moon', value: data.moon),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Nakshatra: ${data.nakshatra}',
            style: context.textStyles.caption?.copyWith(color: context.colors.buttonText?.withAlpha(160)),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.data});
  final PanchangaData data;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            data.nepaliDate,
            style: context.textStyles.headingSmall?.copyWith(
              color: context.colors.buttonText,
              fontSize: 20,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(30),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            data.englishDate,
            style: context.textStyles.labelSmall?.copyWith(color: context.colors.buttonText),
          ),
        ),
      ],
    );
  }
}

class _TimeItem extends StatelessWidget {
  const _TimeItem({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: context.textStyles.labelMedium?.copyWith(color: context.colors.buttonText, fontWeight: FontWeight.w600)),
        Text(label, style: context.textStyles.overline?.copyWith(color: context.colors.buttonText?.withAlpha(160))),
      ],
    );
  }
}