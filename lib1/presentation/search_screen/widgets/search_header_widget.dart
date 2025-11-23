import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class SearchHeaderWidget extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final bool isExpanded;
  final bool isFilterVisible;
  final int activeFiltersCount;
  final Function(String) onSearchSubmitted;
  final VoidCallback onFilterToggle;
  final VoidCallback onVoiceSearch;
  final bool isVoiceActive;

  const SearchHeaderWidget({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.isExpanded,
    required this.isFilterVisible,
    required this.activeFiltersCount,
    required this.onSearchSubmitted,
    required this.onFilterToggle,
    required this.onVoiceSearch,
    required this.isVoiceActive,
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and back button
          if (!isExpanded) ...[
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(
                    Icons.arrow_back,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Expanded(
                  child: Text(
                    'Legal Research',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],

          // Search bar
          Row(
            children: [
              if (isExpanded)
                IconButton(
                  onPressed: () {
                    focusNode.unfocus();
                    if (controller.text.isEmpty) {
                      Navigator.pop(context);
                    }
                  },
                  icon: Icon(
                    Icons.arrow_back,
                    color: theme.colorScheme.onSurface,
                  ),
                ),

              Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Container(
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color:
                            isExpanded
                                ? AppTheme.primary
                                : theme.colorScheme.outline.withAlpha(77),
                        width: isExpanded ? 2 : 1,
                      ),
                    ),
                    child: TextField(
                      controller: controller,
                      focusNode: focusNode,
                      onSubmitted: onSearchSubmitted,
                      decoration: InputDecoration(
                        hintText:
                            isExpanded
                                ? 'Search legal documents, cases, precedents...'
                                : 'Search legal research...',
                        hintStyle: GoogleFonts.inter(
                          fontSize: 14,
                          color: theme.colorScheme.onSurfaceVariant.withAlpha(
                            153,
                          ),
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: theme.colorScheme.onSurfaceVariant,
                          size: 20,
                        ),
                        suffixIcon:
                            isVoiceActive
                                ? _buildVoiceIndicator(theme)
                                : Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (controller.text.isNotEmpty)
                                      IconButton(
                                        onPressed: () {
                                          controller.clear();
                                          focusNode.requestFocus();
                                        },
                                        icon: Icon(
                                          Icons.clear,
                                          size: 20,
                                          color:
                                              theme
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                        ),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(
                                          minWidth: 32,
                                          minHeight: 32,
                                        ),
                                      ),
                                    IconButton(
                                      onPressed: onVoiceSearch,
                                      icon: Icon(
                                        Icons.mic,
                                        size: 20,
                                        color: AppTheme.primary,
                                      ),
                                      padding: EdgeInsets.zero,
                                      constraints: const BoxConstraints(
                                        minWidth: 32,
                                        minHeight: 32,
                                      ),
                                    ),
                                  ],
                                ),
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
                ),
              ),

              if (!isExpanded) const SizedBox(width: 8),

              // Filter button
              if (!isExpanded || isExpanded) _buildFilterButton(theme),
            ],
          ),

          // Active filters indicator
          if (activeFiltersCount > 0 && isExpanded) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppTheme.primary.withAlpha(26),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.filter_alt, size: 16, color: AppTheme.primary),
                  const SizedBox(width: 4),
                  Text(
                    '$activeFiltersCount filter${activeFiltersCount != 1 ? 's' : ''} active',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppTheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildFilterButton(ThemeData theme) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            color:
                isFilterVisible
                    ? AppTheme.primary.withAlpha(26)
                    : theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color:
                  isFilterVisible
                      ? AppTheme.primary
                      : theme.colorScheme.outline.withAlpha(77),
              width: 1,
            ),
          ),
          child: IconButton(
            onPressed: onFilterToggle,
            icon: Icon(
              Icons.tune,
              color:
                  isFilterVisible
                      ? AppTheme.primary
                      : theme.colorScheme.onSurfaceVariant,
              size: 20,
            ),
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          ),
        ),

        // Active filter count badge
        if (activeFiltersCount > 0)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              width: 16,
              height: 16,
              decoration: const BoxDecoration(
                color: AppTheme.accent,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  activeFiltersCount > 9 ? '9+' : activeFiltersCount.toString(),
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildVoiceIndicator(ThemeData theme) {
    return Container(
      width: 40,
      height: 40,
      margin: const EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: AppTheme.accent.withAlpha(26),
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppTheme.accent),
          ),
        ),
      ),
    );
  }
}
