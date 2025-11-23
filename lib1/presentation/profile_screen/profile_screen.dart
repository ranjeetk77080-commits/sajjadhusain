import 'package:flutter/material.dart';
import '../../routes/routes.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
 import '../../theme/app_theme.dart';
import '../../widgets/custom_icon_widget.dart';
import '../../widgets/custom_image_widget.dart';
import 'widgets/account_info_widget.dart';
import 'widgets/preferences_widget.dart';
import 'widgets/profile_header_widget.dart';
import 'widgets/profile_section_widget.dart';
import 'widgets/subscription_status_widget.dart';
import 'widgets/support_widget.dart';
import 'widgets/account_info_widget.dart';
import 'widgets/preferences_widget.dart';
import 'widgets/profile_header_widget.dart';
import 'widgets/profile_section_widget.dart';
import 'widgets/subscription_status_widget.dart';
import 'widgets/support_widget.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _biometricEnabled = false;
  bool _notificationsEnabled = true;
  String _selectedLanguage = 'English';
  String _selectedTheme = 'Light';
  double _fontSize = 14.0;

  // Mock user data - in real app this would come from user service
  final Map<String, dynamic> _userProfile = {
    'name': 'Adv. Priya Sharma',
    'email': 'priya.sharma@legaltech.com',
    'phone': '+91 98765 43210',
    'category': 'Practicing Lawyer',
    'barRegNo': 'D/123/2018',
    'verified': true,
    'profileImage':
        'https://images.unsplash.com/photo-1494790108755-2616b612b786?w=150&h=150&fit=crop&crop=face',
    'subscription': {
      'plan': 'Professional',
      'status': 'Active',
      'expiryDate': '2024-12-31',
      'usage': 0.75,
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              ProfileHeaderWidget(
                userProfile: _userProfile,
                onEditProfile: _onEditProfile,
              ),
              SizedBox(height: 2.h),

              // Account Information Section
              ProfileSectionWidget(
                title: 'Account Information',
                icon: 'person',
                child: AccountInfoWidget(
                  userProfile: _userProfile,
                  onUpdate: _onUpdateProfile,
                ),
              ),

              // Preferences Section
              ProfileSectionWidget(
                title: 'Preferences',
                icon: 'settings',
                child: PreferencesWidget(
                  selectedLanguage: _selectedLanguage,
                  selectedTheme: _selectedTheme,
                  fontSize: _fontSize,
                  notificationsEnabled: _notificationsEnabled,
                  biometricEnabled: _biometricEnabled,
                  onLanguageChanged: _onLanguageChanged,
                  onThemeChanged: _onThemeChanged,
                  onFontSizeChanged: _onFontSizeChanged,
                  onNotificationsToggle: _onNotificationsToggle,
                  onBiometricToggle: _onBiometricToggle,
                ),
              ),

              // Subscription Section
              ProfileSectionWidget(
                title: 'Subscription',
                icon: 'card_membership',
                child: SubscriptionStatusWidget(
                  subscription: _userProfile['subscription'],
                  onUpgrade: _onUpgradeSubscription,
                  onManage: _onManageSubscription,
                ),
              ),

              // Support Section
              ProfileSectionWidget(
                title: 'Support',
                icon: 'help',
                child: SupportWidget(
                  onFAQ: _onFAQ,
                  onContact: _onContact,
                  onExportData: _onExportData,
                ),
              ),

              SizedBox(height: 2.h),

              // Logout Button
              _buildLogoutButton(),

              SizedBox(height: 2.h),

              // Version Info
              _buildVersionInfo(),

              SizedBox(height: 4.h),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: _onLogout,
        icon: CustomIconWidget(
          iconName: 'exit_to_app',
          color: AppTheme.accent,
          size: 18,
        ),
        label: Text(
          'Logout',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            color: AppTheme.accent,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: AppTheme.accent, width: 1.5),
          padding: EdgeInsets.symmetric(vertical: 1.5.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildVersionInfo() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Column(
        children: [
          Text(
            'LegalTech Pro',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            'Version 1.0.0 (Build 100)',
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  void _onEditProfile() {
    // Navigate to edit profile screen
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Navigate to edit profile')));
  }

  void _onUpdateProfile(Map<String, dynamic> updates) {
    setState(() {
      _userProfile.addAll(updates);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated successfully')),
    );
  }

  void _onLanguageChanged(String language) {
    setState(() {
      _selectedLanguage = language;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Language changed to $language')));
  }

  void _onThemeChanged(String theme) {
    setState(() {
      _selectedTheme = theme;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Theme changed to $theme')));
  }

  void _onFontSizeChanged(double fontSize) {
    setState(() {
      _fontSize = fontSize;
    });
  }

  void _onNotificationsToggle(bool enabled) {
    setState(() {
      _notificationsEnabled = enabled;
    });
  }

  void _onBiometricToggle(bool enabled) {
    setState(() {
      _biometricEnabled = enabled;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          enabled
              ? 'Biometric authentication enabled'
              : 'Biometric authentication disabled',
        ),
      ),
    );
  }

  void _onUpgradeSubscription() {
    // Navigate to subscription upgrade screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigate to subscription upgrade')),
    );
  }

  void _onManageSubscription() {
    // Navigate to manage subscription screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Navigate to manage subscription')),
    );
  }

  void _onFAQ() {
    // Navigate to FAQ screen
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Navigate to FAQ')));
  }

  void _onContact() {
    // Open contact options
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Open contact support')));
  }

  void _onExportData() {
    // Export user data
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Exporting user data...')));
  }

  void _onLogout() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Logout'),
          content: const Text(
            'Are you sure you want to logout? Please ensure your data is synced.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Perform logout logic
                Navigator.pushReplacementNamed(context, AppRoutes.login);
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.accent),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );
  }
}
