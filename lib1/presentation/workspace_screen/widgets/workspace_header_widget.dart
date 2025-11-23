import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class WorkspaceHeaderWidget extends StatelessWidget {
  final bool isSearchMode;
  final bool isSelectionMode;
  final int selectedCount;
  final VoidCallback onToggleSearch;
  final VoidCallback onToggleSelection;
  final VoidCallback onSelectAll;
  final VoidCallback onDeleteSelected;
  final VoidCallback onShareSelected;
  final VoidCallback onExportSelected;

  const WorkspaceHeaderWidget({
    super.key,
    required this.isSearchMode,
    required this.isSelectionMode,
    required this.selectedCount,
    required this.onToggleSearch,
    required this.onToggleSelection,
    required this.onSelectAll,
    required this.onDeleteSelected,
    required this.onShareSelected,
    required this.onExportSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outline.withAlpha(51),
            width: 1,
          ),
        ),
      ),
      child:
          isSelectionMode
              ? _buildSelectionHeader(theme)
              : _buildNormalHeader(theme,context),
    );
  }

  Widget _buildNormalHeader(ThemeData theme, BuildContext context) {
    return Row(
      children: [
        if (!isSearchMode) ...[
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          ),
          Expanded(
            child: Text(
              'My Workspace',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ] else ...[
          IconButton(
            onPressed: onToggleSearch,
            icon: Icon(Icons.arrow_back, color: theme.colorScheme.onSurface),
          ),
          Expanded(
            child: Text(
              'Search Workspace',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],

        // Action buttons
        if (!isSearchMode) ...[
          IconButton(
            onPressed: onToggleSearch,
            icon: Icon(Icons.search, color: theme.colorScheme.onSurfaceVariant),
          ),
          IconButton(
            onPressed: onToggleSelection,
            icon: Icon(
              Icons.checklist,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          IconButton(
            onPressed: () {
              // Show workspace menu
            },
            icon: Icon(
              Icons.more_vert,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildSelectionHeader(ThemeData theme) {
    return Row(
      children: [
        IconButton(
          onPressed: onToggleSelection,
          icon: Icon(Icons.close, color: theme.colorScheme.onSurface),
        ),
        Expanded(
          child: Text(
            '$selectedCount selected',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        // Selection actions
        if (selectedCount > 0) ...[
          TextButton(
            onPressed: onSelectAll,
            child: Text(
              'Select All',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: AppTheme.primary,
              ),
            ),
          ),
          IconButton(
            onPressed: onShareSelected,
            icon: Icon(Icons.share, color: theme.colorScheme.onSurfaceVariant),
          ),
          IconButton(
            onPressed: onExportSelected,
            icon: Icon(
              Icons.download,
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          IconButton(
            onPressed: onDeleteSelected,
            icon: const Icon(Icons.delete, color: AppTheme.accent),
          ),
        ],
      ],
    );
  }
}