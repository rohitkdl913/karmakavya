import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/features/home/presentation/model/home_models.dart';

class QuickGrid extends StatelessWidget {
  const QuickGrid({super.key, required this.items});

  final List<QuickItem> items;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: items.length,
      itemBuilder: (_, i) => QuickTile(item: items[i]),
    );
  }
}

class QuickTile extends StatelessWidget {
  const QuickTile({super.key, required this.item});

  final QuickItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: context.colors.divider?.withAlpha(40),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(item.icon, size: 24, color: context.colors.brandColor),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: context.textStyles.labelSmall?.copyWith(
              color: context.colors.textSecondary,
              fontSize: 10,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}