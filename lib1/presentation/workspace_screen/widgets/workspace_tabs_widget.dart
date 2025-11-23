import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class WorkspaceTabsWidget extends StatelessWidget {
  final TabController controller;
  final int selectedIndex;
  final bool isGridView;
  final String sortBy;
  final VoidCallback onToggleView;
  final Function(String) onSortChanged;

  const WorkspaceTabsWidget({
    super.key,
    required this.controller,
    required this.selectedIndex,
    required this.isGridView,
    required this.sortBy,
    required this.onToggleView,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Tabs
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.colorScheme.outline.withAlpha(51)),
          ),
          child: TabBar(
            controller: controller,
            indicator: BoxDecoration(
              color: AppTheme.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            indicatorPadding: const EdgeInsets.all(2),
            dividerColor: Colors.transparent,
            labelStyle: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            ),
            unselectedLabelStyle: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.1,
            ),
            labelColor: Colors.white,
            unselectedLabelColor: theme.colorScheme.onSurfaceVariant,
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bookmark,
                      size: 18,
                      color:
                          selectedIndex == 0
                              ? Colors.white
                              : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    const Text('Bookmarks'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.note_alt,
                      size: 18,
                      color:
                          selectedIndex == 1
                              ? Colors.white
                              : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    const Text('Annotations'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.folder,
                      size: 18,
                      color:
                          selectedIndex == 2
                              ? Colors.white
                              : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 8),
                    const Text('Collections'),
                  ],
                ),
              ),
            ],
          ),
        ),

        // View controls
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Text(
                _getTabDescription(),
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),

              // Sort dropdown
              PopupMenuButton<String>(
                onSelected: onSortChanged,
                initialValue: sortBy,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.colorScheme.outline.withAlpha(77),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.sort,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        _getSortLabel(sortBy),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                ),
                itemBuilder:
                    (context) => [
                      const PopupMenuItem(
                        value: 'recent',
                        child: Text('Recent'),
                      ),
                      const PopupMenuItem(
                        value: 'alphabetical',
                        child: Text('Alphabetical'),
                      ),
                      const PopupMenuItem(
                        value: 'date',
                        child: Text('Date Created'),
                      ),
                      if (selectedIndex == 0) ...[
                        const PopupMenuItem(
                          value: 'category',
                          child: Text('Category'),
                        ),
                        const PopupMenuItem(
                          value: 'jurisdiction',
                          child: Text('Jurisdiction'),
                        ),
                      ],
                    ],
              ),

              const SizedBox(width: 8),

              // View toggle (only for bookmarks and collections)
              if (selectedIndex != 1)
                Container(
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: theme.colorScheme.outline.withAlpha(77),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: !isGridView ? null : onToggleView,
                        icon: Icon(
                          Icons.view_list,
                          size: 16,
                          color:
                              !isGridView
                                  ? AppTheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                        ),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                      IconButton(
                        onPressed: isGridView ? null : onToggleView,
                        icon: Icon(
                          Icons.grid_view,
                          size: 16,
                          color:
                              isGridView
                                  ? AppTheme.primary
                                  : theme.colorScheme.onSurfaceVariant,
                        ),
                        padding: const EdgeInsets.all(8),
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  String _getTabDescription() {
    switch (selectedIndex) {
      case 0:
        return 'Your saved legal documents and cases';
      case 1:
        return 'Notes and highlights from your research';
      case 2:
        return 'Organized collections of legal materials';
      default:
        return '';
    }
  }

  String _getSortLabel(String sortBy) {
    switch (sortBy) {
      case 'recent':
        return 'Recent';
      case 'alphabetical':
        return 'A-Z';
      case 'date':
        return 'Date';
      case 'category':
        return 'Category';
      case 'jurisdiction':
        return 'Jurisdiction';
      default:
        return 'Sort';
    }
  }
}
