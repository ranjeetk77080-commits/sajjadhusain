import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class WorkspaceSearchWidget extends StatelessWidget {
  final TextEditingController controller;
  final Function(String) onQueryChanged;

  const WorkspaceSearchWidget({
    super.key,
    required this.controller,
    required this.onQueryChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: theme.colorScheme.outline.withAlpha(77)),
        ),
        child: TextField(
          controller: controller,
          onChanged: onQueryChanged,
          autofocus: true,
          decoration: InputDecoration(
            hintText: 'Search your workspace content...',
            hintStyle: GoogleFonts.inter(
              fontSize: 14,
              color: theme.colorScheme.onSurfaceVariant.withAlpha(153),
            ),
            prefixIcon: Icon(
              Icons.search,
              color: theme.colorScheme.onSurfaceVariant,
              size: 20,
            ),
            suffixIcon:
                controller.text.isNotEmpty
                    ? IconButton(
                      onPressed: () {
                        controller.clear();
                        onQueryChanged('');
                      },
                      icon: Icon(
                        Icons.clear,
                        size: 20,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    )
                    : null,
            border: InputBorder.none,
            enabledBorder: InputBorder.none,
            focusedBorder: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
          ),
          style: GoogleFonts.inter(
            fontSize: 16,
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
