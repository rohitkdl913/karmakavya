import 'package:flutter/material.dart';
import 'package:karmakavya/core/route/route_config.dart';
import 'package:karmakavya/core/route/route_navigation.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/shared/widgets/branding_section.dart';
import 'package:karmakavya/features/shared/widgets/social_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: kPadding24),
          child: Column(
            children: [
              const Spacer(flex: 3),
              const BrandingSection(),
              const Spacer(flex: 3),
              SocialButton(
                onTap: () => navigateGoNamed(context, RouteName.userSetup),
                label: 'Continue with Google',
                prefix: const GoogleBadge(),
              ),
              const SizedBox(height: kPadding20),
              _SupportLink(),
              const SizedBox(height: kPadding16),
              const _TermsSection(),
              const SizedBox(height: kPadding32),
            ],
          ),
        ),
      ),
    );
  }
}

class _SupportLink extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Having issues authenticating? ',
          style: context.textStyles.caption?.copyWith(color: context.colors.textSecondary),
        ),
        GestureDetector(
          onTap: () {},
          child: Text(
            '@contact',
            style: context.textStyles.caption?.copyWith(color: context.colors.brandColor, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _TermsSection extends StatelessWidget {
  const _TermsSection();

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: context.textStyles.caption?.copyWith(color: context.colors.textSecondary, height: 1.6),
        children: const [
          TextSpan(text: 'By continuing, you agree to our '),
          TextSpan(text: 'Terms & Conditions'),
          TextSpan(text: ' & '),
          TextSpan(text: 'Privacy Policy'),
        ],
      ),
    );
  }
}