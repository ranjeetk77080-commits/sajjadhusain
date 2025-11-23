import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_bottom_bar.dart';

/// Court selector dropdown widget for switching between jurisdictions
class CourtSelectorWidget extends StatelessWidget {
  final String selectedCourt;
  final List<String> courts;
  final ValueChanged<String?> onCourtChanged;

  const CourtSelectorWidget({
    super.key,
    required this.selectedCourt,
    required this.courts,
    required this.onCourtChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: colorScheme.outline,
          width: 1,
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedCourt,
          isExpanded: true,
          icon: CustomIconWidget(
            iconName: 'keyboard_arrow_down',
            color: colorScheme.onSurface,
            size: 20,
          ),
          style: theme.textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
          dropdownColor: colorScheme.surface,
          items: courts.map((String court) {
            return DropdownMenuItem<String>(
              value: court,
              child: Text(
                court,
                style: theme.textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: onCourtChanged,
        ),
      ),
    );
  }
}
