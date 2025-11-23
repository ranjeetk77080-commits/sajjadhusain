import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class PasswordStrengthIndicator extends StatelessWidget {
  final String password;

  const PasswordStrengthIndicator({
    Key? key,
    required this.password,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final strength = _calculatePasswordStrength(password);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 1.h),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 0.5.h,
                decoration: BoxDecoration(
                  color: AppTheme.border,
                  borderRadius: BorderRadius.circular(2),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: strength.progress,
                  child: Container(
                    decoration: BoxDecoration(
                      color: strength.color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(width: 2.w),
            Text(
              strength.label,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: strength.color,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        if (password.isNotEmpty) ...[
          SizedBox(height: 1.h),
          ..._getPasswordRequirements().map((requirement) => Padding(
                padding: EdgeInsets.only(bottom: 0.5.h),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: requirement.isMet
                          ? 'check_circle'
                          : 'radio_button_unchecked',
                      color: requirement.isMet
                          ? AppTheme.success
                          : AppTheme.textSecondary,
                      size: 16,
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        requirement.text,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color: requirement.isMet
                              ? AppTheme.success
                              : AppTheme.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ],
    );
  }

  PasswordStrength _calculatePasswordStrength(String password) {
    if (password.isEmpty) {
      return PasswordStrength(0.0, 'Enter password', AppTheme.textSecondary);
    }

    int score = 0;
    if (password.length >= 8) score++;
    if (password.contains(RegExp(r'[A-Z]'))) score++;
    if (password.contains(RegExp(r'[a-z]'))) score++;
    if (password.contains(RegExp(r'[0-9]'))) score++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) score++;

    switch (score) {
      case 0:
      case 1:
        return PasswordStrength(0.2, 'Very Weak', AppTheme.accent);
      case 2:
        return PasswordStrength(0.4, 'Weak', AppTheme.warning);
      case 3:
        return PasswordStrength(0.6, 'Fair', AppTheme.warning);
      case 4:
        return PasswordStrength(0.8, 'Good', AppTheme.success);
      case 5:
        return PasswordStrength(1.0, 'Strong', AppTheme.success);
      default:
        return PasswordStrength(0.0, 'Enter password', AppTheme.textSecondary);
    }
  }

  List<PasswordRequirement> _getPasswordRequirements() {
    return [
      PasswordRequirement('At least 8 characters', password.length >= 8),
      PasswordRequirement(
          'One uppercase letter', password.contains(RegExp(r'[A-Z]'))),
      PasswordRequirement(
          'One lowercase letter', password.contains(RegExp(r'[a-z]'))),
      PasswordRequirement('One number', password.contains(RegExp(r'[0-9]'))),
      PasswordRequirement('One special character',
          password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))),
    ];
  }
}

class PasswordStrength {
  final double progress;
  final String label;
  final Color color;

  PasswordStrength(this.progress, this.label, this.color);
}

class PasswordRequirement {
  final String text;
  final bool isMet;

  PasswordRequirement(this.text, this.isMet);
}
