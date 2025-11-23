import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_bottom_bar.dart';

/// Filter bottom sheet with collapsible sections
class FilterBottomSheetWidget extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onApplyFilters;

  const FilterBottomSheetWidget({
    super.key,
    required this.currentFilters,
    required this.onApplyFilters,
  });

  @override
  State<FilterBottomSheetWidget> createState() =>
      _FilterBottomSheetWidgetState();
}

class _FilterBottomSheetWidgetState extends State<FilterBottomSheetWidget> {
  late Map<String, dynamic> _filters;
  final Map<String, bool> _expandedSections = {
    'categories': true,
    'dateRange': false,
    'jurisdiction': false,
    'sources': false,
  };

  @override
  void initState() {
    super.initState();
    _filters = Map<String, dynamic>.from(widget.currentFilters);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(theme, colorScheme),
            Flexible(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildCategoriesSection(theme, colorScheme),
                    _buildDateRangeSection(theme, colorScheme),
                    _buildJurisdictionSection(theme, colorScheme),
                    _buildSourcesSection(theme, colorScheme),
                    SizedBox(height: 2.h),
                  ],
                ),
              ),
            ),
            _buildFooter(theme, colorScheme),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Text(
            'Filter News',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              setState(() {
                _filters = {
                  'categories': <String>[],
                  'dateRange': 'all',
                  'jurisdiction': <String>[],
                  'sources': <String>[],
                };
              });
            },
            child: Text(
              'Clear All',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colorScheme.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesSection(ThemeData theme, ColorScheme colorScheme) {
    final categories = [
      'Supreme Court',
      'Corporate Law',
      'Criminal',
      'Constitutional',
      'Tax Law',
      'Civil',
      'Labor Law',
      'IPR',
    ];

    return _buildExpandableSection(
      theme: theme,
      colorScheme: colorScheme,
      title: 'Categories',
      sectionKey: 'categories',
      child: Wrap(
        spacing: 2.w,
        runSpacing: 1.h,
        children: categories.map((category) {
          final isSelected =
              (_filters['categories'] as List<String>).contains(category);
          return FilterChip(
            label: Text(category),
            selected: isSelected,
            onSelected: (selected) {
              HapticFeedback.lightImpact();
              setState(() {
                if (selected) {
                  (_filters['categories'] as List<String>).add(category);
                } else {
                  (_filters['categories'] as List<String>).remove(category);
                }
              });
            },
            selectedColor: colorScheme.primary.withValues(alpha: 0.2),
            checkmarkColor: colorScheme.primary,
            labelStyle: theme.textTheme.labelMedium?.copyWith(
              color: isSelected ? colorScheme.primary : colorScheme.onSurface,
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDateRangeSection(ThemeData theme, ColorScheme colorScheme) {
    final dateRanges = {
      'all': 'All Time',
      'today': 'Today',
      'week': 'This Week',
      'month': 'This Month',
      'year': 'This Year',
    };

    return _buildExpandableSection(
      theme: theme,
      colorScheme: colorScheme,
      title: 'Date Range',
      sectionKey: 'dateRange',
      child: Column(
        children: dateRanges.entries.map((entry) {
          final isSelected = _filters['dateRange'] == entry.key;
          return RadioListTile<String>(
            title: Text(
              entry.value,
              style: theme.textTheme.bodyMedium,
            ),
            value: entry.key,
            groupValue: _filters['dateRange'] as String,
            onChanged: (value) {
              HapticFeedback.lightImpact();
              setState(() {
                _filters['dateRange'] = value;
              });
            },
            activeColor: colorScheme.primary,
            contentPadding: EdgeInsets.zero,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildJurisdictionSection(ThemeData theme, ColorScheme colorScheme) {
    final jurisdictions = [
      'Supreme Court',
      'High Courts',
      'District Courts',
      'Tribunals',
      'International',
    ];

    return _buildExpandableSection(
      theme: theme,
      colorScheme: colorScheme,
      title: 'Jurisdiction',
      sectionKey: 'jurisdiction',
      child: Column(
        children: jurisdictions.map((jurisdiction) {
          final isSelected =
              (_filters['jurisdiction'] as List<String>).contains(jurisdiction);
          return CheckboxListTile(
            title: Text(
              jurisdiction,
              style: theme.textTheme.bodyMedium,
            ),
            value: isSelected,
            onChanged: (selected) {
              HapticFeedback.lightImpact();
              setState(() {
                if (selected == true) {
                  (_filters['jurisdiction'] as List<String>).add(jurisdiction);
                } else {
                  (_filters['jurisdiction'] as List<String>)
                      .remove(jurisdiction);
                }
              });
            },
            activeColor: colorScheme.primary,
            contentPadding: EdgeInsets.zero,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSourcesSection(ThemeData theme, ColorScheme colorScheme) {
    final sources = [
      'Bar & Bench',
      'LiveLaw',
      'The Leaflet',
      'SCC Online',
      'Manupatra',
    ];

    return _buildExpandableSection(
      theme: theme,
      colorScheme: colorScheme,
      title: 'Publication Sources',
      sectionKey: 'sources',
      child: Column(
        children: sources.map((source) {
          final isSelected =
              (_filters['sources'] as List<String>).contains(source);
          return CheckboxListTile(
            title: Text(
              source,
              style: theme.textTheme.bodyMedium,
            ),
            value: isSelected,
            onChanged: (selected) {
              HapticFeedback.lightImpact();
              setState(() {
                if (selected == true) {
                  (_filters['sources'] as List<String>).add(source);
                } else {
                  (_filters['sources'] as List<String>).remove(source);
                }
              });
            },
            activeColor: colorScheme.primary,
            contentPadding: EdgeInsets.zero,
          );
        }).toList(),
      ),
    );
  }

  Widget _buildExpandableSection({
    required ThemeData theme,
    required ColorScheme colorScheme,
    required String title,
    required String sectionKey,
    required Widget child,
  }) {
    final isExpanded = _expandedSections[sectionKey] ?? false;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        border: Border.all(
          color: colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () {
              HapticFeedback.lightImpact();
              setState(() {
                _expandedSections[sectionKey] = !isExpanded;
              });
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.5.h),
              child: Row(
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  CustomIconWidget(
                    iconName: isExpanded ? 'expand_less' : 'expand_more',
                    color: colorScheme.onSurface,
                    size: 6.w,
                  ),
                ],
              ),
            ),
          ),
          if (isExpanded)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
              child: child,
            ),
        ],
      ),
    );
  }

  Widget _buildFooter(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                Navigator.pop(context);
              },
              child: Text('Cancel'),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                HapticFeedback.lightImpact();
                widget.onApplyFilters(_filters);
                Navigator.pop(context);
              },
              child: Text('Apply Filters'),
            ),
          ),
        ],
      ),
    );
  }
}
