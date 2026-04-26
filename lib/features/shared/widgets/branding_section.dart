import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';

class BrandingSection extends StatelessWidget {
  const BrandingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: context.colors.brandColor,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Center(
            child: Text(
              'क',
              style: TextStyle(
                color: context.colors.buttonText,
                fontSize: 32,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
          ),
        ),
        const SizedBox(height: kPadding16),
        Text(
          'Karmakavya',
          style: context.textStyles.headingSmall?.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'संस्कारात् द्विज उच्यते',
          style: context.textStyles.caption?.copyWith(
            color: context.colors.textSecondary,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}