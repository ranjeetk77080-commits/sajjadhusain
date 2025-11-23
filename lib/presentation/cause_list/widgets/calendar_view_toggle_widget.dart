import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Calendar view toggle widget for switching between daily, weekly, and monthly views
class CalendarViewToggleWidget extends StatelessWidget {
  final String selectedView;
  final ValueChanged<String> onViewChanged;

  const CalendarViewToggleWidget({
    super.key,
    required this.selectedView,
    required this.onViewChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: colorScheme.outline,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildToggleButton(
            context: context,
            label: 'Daily',
            value: 'daily',
            isSelected: selectedView == 'daily',
            onTap: () => onViewChanged('daily'),
          ),
          Container(
            width: 1,
            height: 4.h,
            color: colorScheme.outline,
          ),
          _buildToggleButton(
            context: context,
            label: 'Weekly',
            value: 'weekly',
            isSelected: selectedView == 'weekly',
            onTap: () => onViewChanged('weekly'),
          ),
          Container(
            width: 1,
            height: 4.h,
            color: colorScheme.outline,
          ),
          _buildToggleButton(
            context: context,
            label: 'Monthly',
            value: 'monthly',
            isSelected: selectedView == 'monthly',
            onTap: () => onViewChanged('monthly'),
          ),
        ],
      ),
    );
  }

  Widget _buildToggleButton({
    required BuildContext context,
    required String label,
    required String value,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 1.h),
          decoration: BoxDecoration(
            color: isSelected ? colorScheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Center(
            child: Text(
              label,
              style: theme.textTheme.labelLarge?.copyWith(
                color:
                    isSelected ? colorScheme.onPrimary : colorScheme.onSurface,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
