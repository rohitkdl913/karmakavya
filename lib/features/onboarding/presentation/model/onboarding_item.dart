import 'package:flutter/material.dart';
import 'package:karmakavya/core/app/constants.dart';
import 'package:karmakavya/features/onboarding/presentation/widget/language_selector_widget.dart';

class OnboardingItem {
  final String title;
  final String subtitle;
  final String image;
  final Widget? customWidget;

  const OnboardingItem({
    required this.title,
    required this.subtitle,
    required this.image,
    this.customWidget,
  });
}

class OnboardingRepository {
  static const items = [
    OnboardingItem(
      title: 'Perform Puja Easily',
      subtitle: 'Step-by-step guided rituals with puja samagri lists, mantras and audio recitations — all in one place.',
      image: AssetIllustration.meditation,
    ),
    OnboardingItem(
      title: 'Mantras & Astrology',
      subtitle: 'Access daily panchang, auspicious muhurat, rashifal and a full library of sacred mantras and stotras.',
      image: AssetIllustration.meditation,
    ),
    OnboardingItem(
      title: 'Choose Your Language',
      subtitle: 'Select the language you are most comfortable with.',
      image: AssetIllustration.meditation,
      customWidget: LanguageSelectorWidget(),
    ),
  ];
}