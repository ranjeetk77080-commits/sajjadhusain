import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class SupportWidget extends StatelessWidget {
  final VoidCallback? onFAQ;
  final VoidCallback? onContact;
  final VoidCallback? onExportData;

  const SupportWidget({Key? key, this.onFAQ, this.onContact, this.onExportData})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Get Help & Support',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 2.h),

        // FAQ Section
        _buildSupportItem(
          context: context,
          icon: 'help_outline',
          title: 'Frequently Asked Questions',
          subtitle: 'Find answers to common questions',
          onTap: onFAQ,
        ),
        SizedBox(height: 1.5.h),

        // Contact Support
        _buildSupportItem(
          context: context,
          icon: 'support_agent',
          title: 'Contact Support',
          subtitle: 'Get help from our support team',
          onTap: onContact,
          showArrow: true,
        ),
        SizedBox(height: 1.5.h),

        // Legal Resources
        _buildSupportItem(
          context: context,
          icon: 'library_books',
          title: 'Legal Resources',
          subtitle: 'Access guides and documentation',
          onTap: () => _showResourcesBottomSheet(context),
        ),
        SizedBox(height: 1.5.h),

        // Data Export
        _buildSupportItem(
          context: context,
          icon: 'download',
          title: 'Export Your Data',
          subtitle: 'Download your research and bookmarks',
          onTap: onExportData,
          showArrow: true,
        ),
        SizedBox(height: 2.h),

        // Contact Information Card
        _buildContactCard(context),
        SizedBox(height: 2.h),

        // Quick Support Stats
        _buildSupportStats(context),
      ],
    );
  }

  Widget _buildSupportItem({
    required BuildContext context,
    required String icon,
    required String title,
    required String subtitle,
    required VoidCallback? onTap,
    bool showArrow = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppTheme.border, width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(2.w),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: CustomIconWidget(
                iconName: icon,
                color: AppTheme.primary,
                size: 5.w,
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
            if (showArrow)
              CustomIconWidget(
                iconName: 'arrow_forward_ios',
                color: AppTheme.textSecondary,
                size: 4.w,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primary.withValues(alpha: 0.1),
            AppTheme.primary.withValues(alpha: 0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'contact_support',
                color: AppTheme.primary,
                size: 6.w,
              ),
              SizedBox(width: 3.w),
              Text(
                'Need Immediate Help?',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppTheme.primary,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.5.h),

          // Contact Methods
          _buildContactMethod(
            context: context,
            icon: 'email',
            label: 'Email Support',
            value: 'support@legaltech.com',
            subtitle: 'Response within 24 hours',
          ),
          SizedBox(height: 1.h),

          _buildContactMethod(
            context: context,
            icon: 'phone',
            label: 'Phone Support',
            value: '+91-11-1234-5678',
            subtitle: 'Mon-Fri, 9:00 AM - 6:00 PM',
          ),
          SizedBox(height: 1.h),

          _buildContactMethod(
            context: context,
            icon: 'chat',
            label: 'Live Chat',
            value: 'Available Now',
            subtitle: 'Instant support for urgent queries',
          ),
        ],
      ),
    );
  }

  Widget _buildContactMethod({
    required BuildContext context,
    required String icon,
    required String label,
    required String value,
    required String subtitle,
  }) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: icon,
          color: AppTheme.textSecondary,
          size: 4.w,
        ),
        SizedBox(width: 3.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              Text(
                subtitle,
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: AppTheme.textSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSupportStats(BuildContext context) {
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
          Text(
            'Support Statistics',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          SizedBox(height: 1.5.h),
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  context: context,
                  icon: 'timer',
                  value: '< 2 hrs',
                  label: 'Avg Response',
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  context: context,
                  icon: 'thumb_up',
                  value: '98%',
                  label: 'Satisfaction',
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  context: context,
                  icon: 'support',
                  value: '24/7',
                  label: 'Availability',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required BuildContext context,
    required String icon,
    required String value,
    required String label,
  }) {
    return Column(
      children: [
        CustomIconWidget(iconName: icon, color: AppTheme.primary, size: 6.w),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: AppTheme.primary,
          ),
        ),
        Text(
          label,
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: AppTheme.textSecondary),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  void _showResourcesBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (context) => Container(
            padding: EdgeInsets.all(4.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 12.w,
                    height: 0.5.h,
                    decoration: BoxDecoration(
                      color: AppTheme.textSecondary.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  'Legal Resources',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 2.h),

                _buildResourceItem(
                  context: context,
                  icon: 'menu_book',
                  title: 'User Guide',
                  subtitle: 'Complete guide to using the app',
                ),
                SizedBox(height: 1.h),

                _buildResourceItem(
                  context: context,
                  icon: 'video_library',
                  title: 'Video Tutorials',
                  subtitle: 'Step-by-step video guides',
                ),
                SizedBox(height: 1.h),

                _buildResourceItem(
                  context: context,
                  icon: 'gavel',
                  title: 'Legal Documentation',
                  subtitle: 'Terms, privacy policy, and guidelines',
                ),
                SizedBox(height: 1.h),

                _buildResourceItem(
                  context: context,
                  icon: 'update',
                  title: 'What\'s New',
                  subtitle: 'Latest features and updates',
                ),
                SizedBox(height: 2.h),
              ],
            ),
          ),
    );
  }

  Widget _buildResourceItem({
    required BuildContext context,
    required String icon,
    required String title,
    required String subtitle,
  }) {
    return InkWell(
      onTap: () {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Opening $title...')));
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppTheme.border, width: 1),
        ),
        child: Row(
          children: [
            CustomIconWidget(
              iconName: icon,
              color: AppTheme.primary,
              size: 5.w,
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
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            CustomIconWidget(
              iconName: 'arrow_forward_ios',
              color: AppTheme.textSecondary,
              size: 4.w,
            ),
          ],
        ),
      ),
    );
  }
}
