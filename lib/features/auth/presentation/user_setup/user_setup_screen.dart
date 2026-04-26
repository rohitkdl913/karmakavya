import 'package:flutter/material.dart';
import 'package:karmakavya/core/app/di.dart';
import 'package:karmakavya/core/route/route_config.dart';
import 'package:karmakavya/core/route/route_navigation.dart';
import 'package:karmakavya/core/theme/app_colors.dart';
import 'package:karmakavya/core/theme/app_text_style.dart';
import 'package:karmakavya/core/theme/dimension.dart';
import 'package:karmakavya/features/shared/widgets/avatar_picker.dart';
import 'package:karmakavya/features/shared/widgets/nav_icon_button.dart';
import 'package:karmakavya/features/shared/widgets/primary_button.dart';
import 'package:karmakavya/features/auth/presentation/model/user_model.dart';

class UserProfileSetupScreen extends StatefulWidget {
  const UserProfileSetupScreen({super.key});

  @override
  State<UserProfileSetupScreen> createState() => _UserProfileSetupScreenState();
}

class _UserProfileSetupScreenState extends State<UserProfileSetupScreen> {
  int _selectedRole = 0;

  @override
  Widget build(BuildContext context) {
    final user = AuthRepository.currentUser;

    return Scaffold(
      backgroundColor: context.colors.background,
      body: SafeArea(
        child: Column(
          children: [
            _AppBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(kPadding24, kPadding32, kPadding24, kPadding24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const AvatarPicker(),
                    const SizedBox(height: kPadding20),
                    if (user != null) ...[
                      Text(
                        user.name,
                        style: context.textStyles.titleLarge?.copyWith(color: context.colors.textPrimary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        user.email,
                        style: context.textStyles.bodyMedium?.copyWith(color: context.colors.textSecondary),
                      ),
                      if (user.hasPhone) ...[
                        const SizedBox(height: 2),
                        Text(
                          user.phone!,
                          style: context.textStyles.bodyMedium?.copyWith(color: context.colors.textSecondary),
                        ),
                      ],
                    ],
                    const SizedBox(height: kPadding32),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'I am a',
                        style: context.textStyles.labelMedium?.copyWith(color: context.colors.textSecondary),
                      ),
                    ),
                    const SizedBox(height: kPadding12),
                    RoleSelector(
                      selected: _selectedRole,
                      onChanged: (i) => setState(() => _selectedRole = i),
                    ),
                    const SizedBox(height: 8),
                    _RoleDescription(roleIndex: _selectedRole),
                    const SizedBox(height: kPadding32),
                    PrimaryButton(label: 'Continue', onPressed: () {
                      authStateNotifier.login();
                      navigateGoNamed(context, RouteConfig.home);
                    }),
                  ],
                ),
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
      padding: const EdgeInsets.fromLTRB(kPadding16, kPadding16, kPadding16, 0),
      child: Row(
        children: [
          NavIconButton(icon: Icons.arrow_back_ios_new_rounded, onTap: () => Navigator.pop(context)),
          const Spacer(),
          Text(
            'Create your profile',
            style: context.textStyles.labelLarge?.copyWith(color: context.colors.textPrimary, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }
}

class _RoleDescription extends StatelessWidget {
  const _RoleDescription({required this.roleIndex});
  final int roleIndex;

  @override
  Widget build(BuildContext context) {
    final role = AuthRepository.roles[roleIndex];
    return Text(
      role.description,
      style: context.textStyles.caption?.copyWith(color: context.colors.textSecondary),
      textAlign: TextAlign.center,
    );
  }
}

class RoleSelector extends StatelessWidget {
  const RoleSelector({super.key, required this.selected, required this.onChanged});

  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: context.colors.divider?.withAlpha(40),
        borderRadius: BorderRadius.circular(kRadius12),
        border: Border.all(color: context.colors.divider ?? Colors.grey.shade200),
      ),
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          RoleTab(label: AuthRepository.roles[0].label, selected: selected == 0, onTap: () => onChanged(0)),
          RoleTab(label: AuthRepository.roles[1].label, selected: selected == 1, onTap: () => onChanged(1)),
        ],
      ),
    );
  }
}

class RoleTab extends StatelessWidget {
  const RoleTab({super.key, required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: selected ? context.colors.brandColor : Colors.transparent,
            borderRadius: BorderRadius.circular(kRadius8),
          ),
          child: Center(
            child: Text(
              label,
              style: context.textStyles.labelMedium?.copyWith(
                color: selected ? context.colors.buttonText : context.colors.textSecondary,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}