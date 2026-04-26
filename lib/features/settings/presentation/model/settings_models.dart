import 'package:flutter/material.dart';

class SettingsItem {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const SettingsItem({required this.title, this.subtitle, this.trailing, this.onTap});
}

class SettingsSection {
  final String title;
  final List<SettingsItem> items;

  const SettingsSection({required this.title, required this.items});
}

class SettingsRepository {
  static const sections = [
    SettingsSection(
      title: 'Appearance',
      items: [
        SettingsItem(title: 'Theme', subtitle: 'System default'),
      ],
    ),
    SettingsSection(
      title: 'Language',
      items: [
        SettingsItem(title: 'Script scale', subtitle: 'A'),
        SettingsItem(title: 'Language selection', subtitle: 'English (en)'),
      ],
    ),
    SettingsSection(
      title: 'Spiritual',
      items: [
        SettingsItem(title: 'Spiritual Reminder', subtitle: 'Brahma muhurata'),
        SettingsItem(title: 'Verse of the day', subtitle: 'Enabled'),
      ],
    ),
    SettingsSection(
      title: 'App settings',
      items: [
        SettingsItem(title: 'Cache management', subtitle: 'Delete offline stored image, texts & pdfs'),
        SettingsItem(title: 'Help & support'),
        SettingsItem(title: 'About'),
      ],
    ),
  ];
}