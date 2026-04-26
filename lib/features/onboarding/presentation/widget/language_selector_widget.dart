import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/onboarding/presentation/model/language.dart';

class LanguageSelectorWidget extends StatefulWidget {
  const LanguageSelectorWidget({super.key});

  @override
  State<LanguageSelectorWidget> createState() => _LanguageSelectorWidgetState();
}

class _LanguageSelectorWidgetState extends State<LanguageSelectorWidget> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Choose Your Language', style: context.textStyles.headingSmall),
        const SizedBox(height: 6),
        Text(
          'Select the language you are most comfortable with.',
          style: context.textStyles.bodyMedium,
        ),
        const SizedBox(height: 20),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              children: [
                ...languages.asMap().entries.map((e) {
                  final index = e.key;
                  final lang = e.value;
                  final isSelected = index == _selected;
          
                  return GestureDetector(
                    onTap: () => setState(() => _selected = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: kPadding16,
                        vertical: kPadding12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? context.colors.brandColor?.withAlpha(12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(kRadius12),
                        border: Border.all(
                          color: isSelected
                              ? context.colors.brandColor ?? Colors.orange
                              : context.colors.divider ?? Colors.grey.shade200,
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? context.colors.brandColor?.withAlpha(20)
                                  : context.colors.divider?.withAlpha(80),
                              borderRadius: BorderRadius.circular(kRadius8),
                            ),
                            child: Center(
                              child: Text(
                                lang.code,
                                style: context.textStyles.labelMedium?.copyWith(
                                  color: isSelected
                                      ? context.colors.brandColor
                                      : context.colors.textSecondary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: kPadding12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  lang.label,
                                  style: context.textStyles.tileTitle?.copyWith(
                                    color: isSelected
                                        ? context.colors.brandColor
                                        : context.colors.textPrimary,
                                  ),
                                ),
                                Text(
                                  lang.native,
                                  style: context.textStyles.tileSubtitle
                                      ?.copyWith(
                                        color: context.colors.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            child: isSelected
                                ? Icon(
                                    Icons.check_circle_rounded,
                                    key: const ValueKey('checked'),
                                    color: context.colors.brandColor,
                                    size: 20,
                                  )
                                : Icon(
                                    Icons.circle_outlined,
                                    key: const ValueKey('unchecked'),
                                    color: context.colors.divider,
                                    size: 20,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                
              ],
            ),
          ),
        ),
      ],
    );
  }
}
