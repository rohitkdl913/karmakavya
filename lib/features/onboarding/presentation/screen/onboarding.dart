import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:karmakavya/core/app/app_text.dart';
import 'package:karmakavya/core/route/route_config.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/shared/widgets/primary_button.dart';
import 'package:karmakavya/features/onboarding/presentation/model/onboarding_item.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  List<OnboardingItem> get _items => OnboardingRepository.items;
  bool get _isLast => _currentIndex == _items.length - 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 4,
              child: PageView.builder(
                controller: _controller,
                itemCount: _items.length,
                onPageChanged: (i) => setState(() => _currentIndex = i),
                itemBuilder: (_, i) => _OnboardingContent(item: _items[i]),
              ),
            ),
            Expanded(
              flex: 3,
              child: _BottomSection(
                item: _items[_currentIndex],
                isLast: _isLast,
                currentIndex: _currentIndex,
                totalPages: _items.length,
                onNext: () => _controller.nextPage(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeOut,
                ),
                onFinish: () => context.go(RouteConfig.auth),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingContent extends StatelessWidget {
  const _OnboardingContent({required this.item});
  final OnboardingItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kPadding24),
      child: Center(child: SvgPicture.asset(item.image)),
    );
  }
}

class _BottomSection extends StatelessWidget {
  const _BottomSection({
    required this.item,
    required this.isLast,
    required this.currentIndex,
    required this.totalPages,
    required this.onNext,
    required this.onFinish,
  });

  final OnboardingItem item;
  final bool isLast;
  final int currentIndex;
  final int totalPages;
  final VoidCallback onNext;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        kPadding24,
        kPadding20,
        kPadding24,
        kPadding16,
      ),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(kRadius16),
        ),
        border: Border(
          top: BorderSide(
            color: context.colors.divider ?? Colors.grey.shade200,
            width: 1.5,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child:
                item.customWidget ??
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(item.title, style: context.textStyles.headingSmall),
                    const SizedBox(height: 6),
                    Text(item.subtitle, style: context.textStyles.bodyMedium),
                  ],
                ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _PageIndicator(
                currentIndex: currentIndex,
                totalPages: totalPages,
              ),
              PrimaryButton(
                label: isLast ? 'Finish' : AppText.next,
                onPressed: isLast ? onFinish : onNext,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator({required this.currentIndex, required this.totalPages});
  final int currentIndex;
  final int totalPages;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(totalPages, (index) {
        final isSelected = index == currentIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(right: 6),
          width: isSelected ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isSelected
                ? context.colors.brandColor
                : context.colors.brandColor?.withAlpha(50),
            borderRadius: BorderRadius.circular(kRadiusFull),
          ),
        );
      }),
    );
  }
}
