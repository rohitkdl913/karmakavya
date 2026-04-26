import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/settings/presentation/model/settings_models.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            _AppBar(),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: kPadding16),
                itemCount: SettingsRepository.sections.length,
                itemBuilder: (_, i) {
                  final section = SettingsRepository.sections[i];
                  return _SettingsSection(section: section);
                },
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
            'Settings',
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

class _SettingsSection extends StatelessWidget {
  const _SettingsSection({required this.section});
  final SettingsSection section;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 8),
          child: Text(
            section.title,
            style: context.textStyles.labelMedium?.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: context.colors.background,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: context.colors.divider ?? Colors.grey.shade200,
            ),
          ),
          child: Column(
            children: section.items.asMap().entries.map((e) {
              final index = e.key;
              final item = e.value;
              final isLast = index == section.items.length - 1;
              return _SettingsItem(item: item, isLast: isLast);
            }).toList(),
          ),
        ),
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  const _SettingsItem({required this.item, required this.isLast});
  final SettingsItem item;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: item.onTap ?? () {},
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: context.textStyles.bodyMedium?.copyWith(
                          color: context.colors.textPrimary,
                        ),
                      ),
                      if (item.subtitle != null)
                        Text(
                          item.subtitle!,
                          style: context.textStyles.caption?.copyWith(
                            color: context.colors.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
                if (item.trailing != null)
                  item.trailing!
                else
                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: context.colors.textSecondary,
                  ),
              ],
            ),
          ),
        ),
        if (!isLast) Divider(height: 1, color: context.colors.divider),
      ],
    );
  }
}
