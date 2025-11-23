import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class PreferencesWidget extends StatelessWidget {
  final String selectedLanguage;
  final String selectedTheme;
  final double fontSize;
  final bool notificationsEnabled;
  final bool biometricEnabled;
  final Function(String) onLanguageChanged;
  final Function(String) onThemeChanged;
  final Function(double) onFontSizeChanged;
  final Function(bool) onNotificationsToggle;
  final Function(bool) onBiometricToggle;

  const PreferencesWidget({
    Key? key,
    required this.selectedLanguage,
    required this.selectedTheme,
    required this.fontSize,
    required this.notificationsEnabled,
    required this.biometricEnabled,
    required this.onLanguageChanged,
    required this.onThemeChanged,
    required this.onFontSizeChanged,
    required this.onNotificationsToggle,
    required this.onBiometricToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Customize Your Experience',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 2.h),

        // Language Preference
        _buildPreferenceItem(
          context: context,
          icon: 'language',
          title: 'Language',
          subtitle: 'Choose your preferred language',
          child: _buildLanguageSelector(context),
        ),
        SizedBox(height: 1.5.h),

        // Theme Preference
        _buildPreferenceItem(
          context: context,
          icon: 'palette',
          title: 'Theme',
          subtitle: 'Choose your preferred theme',
          child: _buildThemeSelector(context),
        ),
        SizedBox(height: 1.5.h),

        // Font Size
        _buildPreferenceItem(
          context: context,
          icon: 'text_fields',
          title: 'Reading Font Size',
          subtitle: 'Adjust text size for better readability',
          child: _buildFontSizeSlider(context),
        ),
        SizedBox(height: 1.5.h),

        // Notifications
        _buildSwitchItem(
          context: context,
          icon: 'notifications',
          title: 'Push Notifications',
          subtitle: 'Receive updates and alerts',
          value: notificationsEnabled,
          onChanged: onNotificationsToggle,
        ),
        SizedBox(height: 1.5.h),

        // Biometric Authentication
        _buildSwitchItem(
          context: context,
          icon: 'fingerprint',
          title: 'Biometric Authentication',
          subtitle: 'Use fingerprint or face ID for secure access',
          value: biometricEnabled,
          onChanged: onBiometricToggle,
        ),
      ],
    );
  }

  Widget _buildPreferenceItem({
    required BuildContext context,
    required String icon,
    required String title,
    required String subtitle,
    required Widget child,
  }) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(1.5.w),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: CustomIconWidget(
                  iconName: icon,
                  color: AppTheme.primary,
                  size: 4.w,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),
          child,
        ],
      ),
    );
  }

  Widget _buildSwitchItem({
    required BuildContext context,
    required String icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(1.5.w),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: CustomIconWidget(
              iconName: icon,
              color: AppTheme.primary,
              size: 4.w,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }

  Widget _buildLanguageSelector(BuildContext context) {
    final languages = ['English', 'Hindi', 'Bengali', 'Tamil', 'Telugu'];

    return Wrap(
      spacing: 2.w,
      runSpacing: 1.h,
      children:
          languages.map((language) {
            final isSelected = language == selectedLanguage;
            return GestureDetector(
              onTap: () => onLanguageChanged(language),
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: isSelected ? AppTheme.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected ? AppTheme.primary : AppTheme.border,
                    width: 1.5,
                  ),
                ),
                child: Text(
                  language,
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: isSelected ? Colors.white : AppTheme.textPrimary,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }

  Widget _buildThemeSelector(BuildContext context) {
    final themes = ['Light', 'Dark', 'System'];

    return Row(
      children:
          themes.map((theme) {
            final isSelected = theme == selectedTheme;
            return Expanded(
              child: GestureDetector(
                onTap: () => onThemeChanged(theme),
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 1.w),
                  padding: EdgeInsets.symmetric(vertical: 1.h),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.primary : Colors.transparent,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? AppTheme.primary : AppTheme.border,
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    children: [
                      CustomIconWidget(
                        iconName: _getThemeIcon(theme),
                        color:
                            isSelected ? Colors.white : AppTheme.textSecondary,
                        size: 5.w,
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        theme,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color:
                              isSelected ? Colors.white : AppTheme.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
    );
  }

  Widget _buildFontSizeSlider(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Small',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppTheme.textSecondary),
            ),
            Text(
              'Large',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppTheme.textSecondary),
            ),
          ],
        ),
        Slider(
          value: fontSize,
          min: 12.0,
          max: 20.0,
          divisions: 8,
          onChanged: onFontSizeChanged,
        ),
        SizedBox(height: 1.h),
        Container(
          padding: EdgeInsets.all(2.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: AppTheme.border, width: 1),
          ),
          child: Text(
            'Sample legal text with current font size',
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontSize: fontSize),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  String _getThemeIcon(String theme) {
    switch (theme.toLowerCase()) {
      case 'light':
        return 'light_mode';
      case 'dark':
        return 'dark_mode';
      case 'system':
        return 'settings';
      default:
        return 'brightness_auto';
    }
  }
}
