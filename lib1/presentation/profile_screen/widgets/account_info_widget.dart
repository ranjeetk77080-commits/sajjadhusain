import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class AccountInfoWidget extends StatefulWidget {
  final Map<String, dynamic> userProfile;
  final Function(Map<String, dynamic>) onUpdate;

  const AccountInfoWidget({
    Key? key,
    required this.userProfile,
    required this.onUpdate,
  }) : super(key: key);

  @override
  State<AccountInfoWidget> createState() => _AccountInfoWidgetState();
}

class _AccountInfoWidgetState extends State<AccountInfoWidget> {
  bool _isEditing = false;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _barRegController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: widget.userProfile['name'] ?? '',
    );
    _emailController = TextEditingController(
      text: widget.userProfile['email'] ?? '',
    );
    _phoneController = TextEditingController(
      text: widget.userProfile['phone'] ?? '',
    );
    _barRegController = TextEditingController(
      text: widget.userProfile['barRegNo'] ?? '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _barRegController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Account Details',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            TextButton.icon(
              onPressed: _toggleEdit,
              icon: CustomIconWidget(
                iconName: _isEditing ? 'close' : 'edit',
                color: AppTheme.primary,
                size: 4.w,
              ),
              label: Text(
                _isEditing ? 'Cancel' : 'Edit',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 2.h),

        // Name Field
        _buildInfoField(
          icon: 'person',
          label: 'Full Name',
          controller: _nameController,
          isEditing: _isEditing,
        ),
        SizedBox(height: 1.5.h),

        // Email Field
        _buildInfoField(
          icon: 'email',
          label: 'Email Address',
          controller: _emailController,
          isEditing: _isEditing,
          keyboardType: TextInputType.emailAddress,
        ),
        SizedBox(height: 1.5.h),

        // Phone Field
        _buildInfoField(
          icon: 'phone',
          label: 'Phone Number',
          controller: _phoneController,
          isEditing: _isEditing,
          keyboardType: TextInputType.phone,
        ),
        SizedBox(height: 1.5.h),

        // Professional Category
        _buildStaticInfo(
          icon: 'work',
          label: 'Professional Category',
          value: widget.userProfile['category'] ?? 'Legal Professional',
        ),
        SizedBox(height: 1.5.h),

        // Bar Registration Number
        _buildInfoField(
          icon: 'badge',
          label: 'Bar Registration Number',
          controller: _barRegController,
          isEditing: _isEditing,
        ),
        SizedBox(height: 1.5.h),

        // Verification Status
        _buildVerificationStatus(),

        if (_isEditing) ...[
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: _toggleEdit,
                  child: const Text('Cancel'),
                ),
              ),
              SizedBox(width: 4.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: _saveChanges,
                  child: const Text('Save Changes'),
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildInfoField({
    required String icon,
    required String label,
    required TextEditingController controller,
    required bool isEditing,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
          ),
        ),
        SizedBox(height: 0.5.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: isEditing ? Colors.white : AppTheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isEditing ? AppTheme.primary : AppTheme.border,
              width: isEditing ? 1.5 : 1,
            ),
          ),
          child: Row(
            children: [
              CustomIconWidget(
                iconName: icon,
                color: AppTheme.textSecondary,
                size: 4.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child:
                    isEditing
                        ? TextField(
                          controller: controller,
                          keyboardType: keyboardType,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                          style: Theme.of(context).textTheme.bodyMedium,
                        )
                        : Text(
                          controller.text.isEmpty
                              ? 'Not provided'
                              : controller.text,
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(
                            color:
                                controller.text.isEmpty
                                    ? AppTheme.textSecondary
                                    : AppTheme.textPrimary,
                          ),
                        ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStaticInfo({
    required String icon,
    required String label,
    required String value,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
          ),
        ),
        SizedBox(height: 0.5.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          decoration: BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppTheme.border, width: 1),
          ),
          child: Row(
            children: [
              CustomIconWidget(
                iconName: icon,
                color: AppTheme.textSecondary,
                size: 4.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  value,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationStatus() {
    final bool isVerified = widget.userProfile['verified'] == true;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Verification Status',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.textSecondary,
          ),
        ),
        SizedBox(height: 0.5.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
          decoration: BoxDecoration(
            color:
                isVerified
                    ? AppTheme.success.withValues(alpha: 0.1)
                    : AppTheme.warning.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isVerified ? AppTheme.success : AppTheme.warning,
              width: 1,
            ),
          ),
          child: Row(
            children: [
              CustomIconWidget(
                iconName: isVerified ? 'verified' : 'warning',
                color: isVerified ? AppTheme.success : AppTheme.warning,
                size: 4.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  isVerified ? 'Verified Professional' : 'Verification Pending',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isVerified ? AppTheme.success : AppTheme.warning,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (!isVerified)
                TextButton(
                  onPressed: _requestVerification,
                  child: Text(
                    'Verify Now',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.warning,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (isVerified) ...[
          SizedBox(height: 0.5.h),
          Text(
            'Your professional credentials have been verified by the Bar Council.',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: AppTheme.textSecondary,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }

  void _toggleEdit() {
    setState(() {
      _isEditing = !_isEditing;
      if (!_isEditing) {
        // Reset controllers to original values
        _nameController.text = widget.userProfile['name'] ?? '';
        _emailController.text = widget.userProfile['email'] ?? '';
        _phoneController.text = widget.userProfile['phone'] ?? '';
        _barRegController.text = widget.userProfile['barRegNo'] ?? '';
      }
    });
  }

  void _saveChanges() {
    final updates = {
      'name': _nameController.text.trim(),
      'email': _emailController.text.trim(),
      'phone': _phoneController.text.trim(),
      'barRegNo': _barRegController.text.trim(),
    };

    widget.onUpdate(updates);
    setState(() {
      _isEditing = false;
    });
  }

  void _requestVerification() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Verification request submitted. You will be contacted within 2-3 business days.',
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}
