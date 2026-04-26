import 'package:flutter/material.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/home/data/home_repository.dart';
import 'package:karmakavya/features/home/presentation/widget/panchanga_card.dart';
import 'package:karmakavya/features/home/presentation/widget/quick_grid.dart';
import 'package:karmakavya/features/home/presentation/widget/rashifal_card.dart';
import 'package:karmakavya/features/home/presentation/widget/festivals_card.dart';
import 'package:karmakavya/features/home/presentation/widget/bhakti_sadana_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            _AppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: kPadding16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: kPadding12),
                    PanchangaCard(data: HomeRepository.panchanga),
                    const SizedBox(height: kPadding20),
                    QuickGrid(items: HomeRepository.quickItems),
                    const SizedBox(height: kPadding20),
                    _SectionHeader(title: "Today's Rashifal"),
                    const SizedBox(height: kPadding8),
                    RashifalCard(data: HomeRepository.rashifal),
                    const SizedBox(height: kPadding20),
                    _SectionHeader(title: 'Upcoming Festivals'),
                    const SizedBox(height: kPadding8),
                    FestivalsCard(festivals: HomeRepository.festivals),
                    const SizedBox(height: kPadding20),
                    _SectionHeader(title: 'Bhakti Sadana'),
                    const SizedBox(height: kPadding8),
                    BhaktiSadanaCard(items: HomeRepository.bhaktiItems),
                    const SizedBox(height: kPadding24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _BottomNavBar(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kPadding16, kPadding12, kPadding16, 4),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: context.colors.brandColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                'क',
                style: TextStyle(
                  color: context.colors.buttonText,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  height: 1,
                ),
              ),
            ),
          ),
          const SizedBox(width: kPadding8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'bugso1',
                style: context.textStyles.labelLarge?.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'संस्कारात् द्विज उच्यते',
                style: context.textStyles.overline?.copyWith(
                  color: context.colors.textSecondary,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
          const Spacer(),
          Icon(Icons.notifications_outlined, size: 22, color: context.colors.textSecondary),
          const SizedBox(width: kPadding12),
          CircleAvatar(
            radius: 16,
            backgroundColor: context.colors.divider?.withAlpha(60),
            child: Icon(Icons.person_outline_rounded, size: 18, color: context.colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title, style: context.textStyles.labelLarge?.copyWith(color: context.colors.textPrimary, fontWeight: FontWeight.w600)),
        const Spacer(),
        Text('See more', style: context.textStyles.labelSmall?.copyWith(color: context.colors.brandColor, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _BottomNavBar extends StatelessWidget {
  const _BottomNavBar({required this.currentIndex, required this.onTap});
  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _items = [
    (Icons.home_rounded, 'Home'),
    (Icons.explore_outlined, 'Explore'),
    (Icons.calendar_month_rounded, 'Panchanga'),
    (Icons.chat_bubble_outline_rounded, 'Chat'),
    (Icons.settings_outlined, 'Settings'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: context.colors.background,
        border: Border(top: BorderSide(color: context.colors.divider ?? Colors.grey.shade300, width: 1)),
      ),
      child: Row(
        children: List.generate(_items.length, (i) {
          final active = i == currentIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(_items[i].$1, size: 22, color: active ? context.colors.brandColor : context.colors.textSecondary),
                  const SizedBox(height: 3),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: active ? 4 : 0,
                    height: 4,
                    decoration: BoxDecoration(
                      color: context.colors.brandColor,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}