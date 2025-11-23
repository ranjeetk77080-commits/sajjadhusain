import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_bottom_bar.dart';

class SubscriptionStatusWidget extends StatelessWidget {
  final Map<String, dynamic> subscription;
  final VoidCallback? onUpgrade;
  final VoidCallback? onManage;

  const SubscriptionStatusWidget({
    Key? key,
    required this.subscription,
    this.onUpgrade,
    this.onManage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String plan = subscription['plan'] ?? 'Free';
    final String status = subscription['status'] ?? 'Inactive';
    final double usage = subscription['usage'] ?? 0.0;
    final String expiryDate = subscription['expiryDate'] ?? '';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Current Plan',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            _buildStatusBadge(context, status),
          ],
        ),
        SizedBox(height: 2.h),

        // Plan Details Card
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                ?_getPlanColor(plan),
                _getPlanColor(plan).withValues(alpha: 0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomIconWidget(
                    iconName: _getPlanIcon(plan),
                    color: Colors.white,
                    size: 6.w,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$plan Plan',
                          style: Theme.of(
                            context,
                          ).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (expiryDate.isNotEmpty)
                          Text(
                            'Valid until: ${_formatDate(expiryDate)}',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 2.h),

              // Usage Progress
              if (usage > 0) ...[
                Text(
                  'Usage This Month',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 1.h),
                LinearProgressIndicator(
                  value: usage,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  '${(usage * 100).toInt()}% used',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: 2.h),

        // Plan Features
        _buildPlanFeatures(context, plan),
        SizedBox(height: 2.h),

        // Action Buttons
        Row(
          children: [
            if (plan != 'Professional') ...[
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: onUpgrade,
                  icon: CustomIconWidget(
                    iconName: 'upgrade',
                    color: Colors.white,
                    size: 4.w,
                  ),
                  label: const Text('Upgrade Plan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    padding: EdgeInsets.symmetric(vertical: 1.5.h),
                  ),
                ),
              ),
              SizedBox(width: 3.w),
            ],
            Expanded(
              child: OutlinedButton.icon(
                onPressed: onManage,
                icon: CustomIconWidget(
                  iconName: 'settings',
                  color: AppTheme.primary,
                  size: 4.w,
                ),
                label: const Text('Manage'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                ),
              ),
            ),
          ],
        ),

        if (_shouldShowUpgradePrompt(plan, usage)) ...[
          SizedBox(height: 2.h),
          _buildUpgradePrompt(context),
        ],
      ],
    );
  }

  Widget _buildStatusBadge(BuildContext context, String status) {
    final Color color =
        status.toLowerCase() == 'active' ? AppTheme.success : AppTheme.warning;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 2.w,
            height: 2.w,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 1.w),
          Text(
            status,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanFeatures(BuildContext context, String plan) {
    final List<Map<String, dynamic>> features = _getPlanFeatures(plan);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Plan Features',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 1.h),
        ...features.map(
          (feature) => Padding(
            padding: EdgeInsets.only(bottom: 0.5.h),
            child: Row(
              children: [
                CustomIconWidget(
                  iconName: feature['available'] ? 'check_circle' : 'cancel',
                  color:
                      feature['available']
                          ? AppTheme.success
                          : AppTheme.textSecondary,
                  size: 4.w,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    feature['name'],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color:
                          feature['available']
                              ? AppTheme.textPrimary
                              : AppTheme.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpgradePrompt(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.warning, width: 1),
      ),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: 'info',
            color: AppTheme.warning,
            size: 5.w,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Consider Upgrading',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: AppTheme.warning,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'You\'re approaching your usage limit. Upgrade for unlimited access.',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color? _getPlanColor(String plan) {
    switch (plan.toLowerCase()) {
      case 'professional':
        return AppTheme.primary;
      case 'premium':
        return AppTheme.accent;
      case 'student':
        return AppTheme.success;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getPlanIcon(String plan) {
    switch (plan.toLowerCase()) {
      case 'professional':
        return 'work';
      case 'premium':
        return 'star';
      case 'student':
        return 'school';
      default:
        return 'person';
    }
  }

  List<Map<String, dynamic>> _getPlanFeatures(String plan) {
    switch (plan.toLowerCase()) {
      case 'professional':
        return [
          {'name': 'Unlimited case searches', 'available': true},
          {'name': 'AI-powered summaries', 'available': true},
          {'name': 'Advanced filtering', 'available': true},
          {'name': 'Priority support', 'available': true},
          {'name': 'Data export', 'available': true},
        ];
      case 'premium':
        return [
          {'name': 'Unlimited case searches', 'available': true},
          {'name': 'AI-powered summaries', 'available': true},
          {'name': 'Advanced filtering', 'available': true},
          {'name': 'Standard support', 'available': true},
          {'name': 'Data export', 'available': false},
        ];
      case 'student':
        return [
          {'name': 'Limited case searches (100/month)', 'available': true},
          {'name': 'Basic summaries', 'available': true},
          {'name': 'Standard filtering', 'available': true},
          {'name': 'Community support', 'available': true},
          {'name': 'Data export', 'available': false},
        ];
      default:
        return [
          {'name': 'Limited case searches (10/month)', 'available': true},
          {'name': 'Basic features only', 'available': true},
          {'name': 'Community support', 'available': true},
          {'name': 'Advanced features', 'available': false},
          {'name': 'Data export', 'available': false},
        ];
    }
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return '${date.day}/${date.month}/${date.year}';
    } catch (e) {
      return dateString;
    }
  }

  bool _shouldShowUpgradePrompt(String plan, double usage) {
    return plan.toLowerCase() != 'professional' && usage > 0.8;
  }
}

extension on Color? {
  withValues({required double alpha}) {}
}
