import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/home/presentation/model/home_models.dart';

class BhaktiSadanaCard extends StatelessWidget {
  const BhaktiSadanaCard({super.key, required this.items});

  final List<BhaktiItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kPadding12),
      decoration: BoxDecoration(
        color: context.colors.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: context.colors.divider ?? Colors.grey.shade300),
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3.5,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: items.length,
        itemBuilder: (_, i) => _BhaktiTile(item: items[i]),
      ),
    );
  }
}

class _BhaktiTile extends StatelessWidget {
  const _BhaktiTile({required this.item});
  final BhaktiItem item;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: context.colors.divider?.withAlpha(40),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Icon(item.icon, size: 18, color: context.colors.brandColor),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                item.label,
                style: context.textStyles.labelSmall?.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}