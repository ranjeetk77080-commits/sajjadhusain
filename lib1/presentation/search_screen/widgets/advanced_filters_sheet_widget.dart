import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class AdvancedFiltersSheetWidget extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onFiltersApplied;

  const AdvancedFiltersSheetWidget({
    super.key,
    required this.currentFilters,
    required this.onFiltersApplied,
  });

  @override
  State<AdvancedFiltersSheetWidget> createState() =>
      _AdvancedFiltersSheetWidgetState();
}

class _AdvancedFiltersSheetWidgetState
    extends State<AdvancedFiltersSheetWidget> {
  late Map<String, dynamic> _filters;

  final List<String> _jurisdictions = [
    'Federal',
    'Supreme Court',
    'High Court',
    'Appeal Court',
    'District Court',
    'Constitutional',
    'State',
    'Local',
  ];

  final List<String> _caseTypes = [
    'Civil Rights',
    'Corporate Law',
    'Criminal Law',
    'Family Law',
    'Employment Law',
    'Intellectual Property',
    'Tax Law',
    'Environmental Law',
    'Healthcare Law',
    'Commercial Law',
    'Constitutional Law',
  ];

  final List<String> _courts = [
    'Supreme Court',
    'Federal Court',
    'High Court',
    'Appeal Court',
    'District Court',
    'Magistrate Court',
    'Tribunal',
    'Administrative Court',
  ];

  @override
  void initState() {
    super.initState();
    _filters = Map<String, dynamic>.from(widget.currentFilters);

    // Initialize with default values if empty
    _filters.putIfAbsent('jurisdictions', () => <String>[]);
    _filters.putIfAbsent('caseTypes', () => <String>[]);
    _filters.putIfAbsent('courts', () => <String>[]);
    _filters.putIfAbsent('dateRange', () => 'all');
    _filters.putIfAbsent('relevanceThreshold', () => 70.0);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurfaceVariant.withAlpha(77),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withAlpha(51),
                ),
              ),
            ),
            child: Row(
              children: [
                Text(
                  'Advanced Filters',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: _clearAllFilters,
                  child: Text(
                    'Clear All',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.accent,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filter content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildJurisdictionFilter(theme),
                  const SizedBox(height: 24),
                  _buildCaseTypeFilter(theme),
                  const SizedBox(height: 24),
                  _buildCourtFilter(theme),
                  const SizedBox(height: 24),
                  _buildDateRangeFilter(theme),
                  const SizedBox(height: 24),
                  _buildRelevanceFilter(theme),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Action buttons
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: theme.colorScheme.outline.withAlpha(51)),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _applyFilters,
                    child: Text('Apply Filters (${_getActiveFilterCount()})'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildJurisdictionFilter(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jurisdiction',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              _jurisdictions.map((jurisdiction) {
                final isSelected = (_filters['jurisdictions'] as List<String>)
                    .contains(jurisdiction);
                return _buildFilterChip(
                  context,
                  jurisdiction,
                  isSelected,
                  () => _toggleListFilter('jurisdictions', jurisdiction),
                );
              }).toList(),
        ),
      ],
    );
  }

  Widget _buildCaseTypeFilter(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Case Type',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              _caseTypes.map((caseType) {
                final isSelected = (_filters['caseTypes'] as List<String>)
                    .contains(caseType);
                return _buildFilterChip(
                  context,
                  caseType,
                  isSelected,
                  () => _toggleListFilter('caseTypes', caseType),
                );
              }).toList(),
        ),
      ],
    );
  }

  Widget _buildCourtFilter(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Court',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children:
              _courts.map((court) {
                final isSelected = (_filters['courts'] as List<String>)
                    .contains(court);
                return _buildFilterChip(
                  context,
                  court,
                  isSelected,
                  () => _toggleListFilter('courts', court),
                );
              }).toList(),
        ),
      ],
    );
  }

  Widget _buildDateRangeFilter(ThemeData theme) {
    final options = [
      'all',
      'last_month',
      'last_3_months',
      'last_year',
      'last_5_years',
    ];
    final labels = [
      'All Time',
      'Last Month',
      'Last 3 Months',
      'Last Year',
      'Last 5 Years',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date Range',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Column(
          children:
              options.asMap().entries.map((entry) {
                final index = entry.key;
                final option = entry.value;
                return RadioListTile<String>(
                  title: Text(labels[index]),
                  value: option,
                  groupValue: _filters['dateRange'],
                  onChanged: (value) {
                    setState(() {
                      _filters['dateRange'] = value;
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
        ),
      ],
    );
  }

  Widget _buildRelevanceFilter(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Minimum Relevance Score',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Text('${(_filters['relevanceThreshold'] as double).round()}%'),
            Expanded(
              child: Slider(
                value: _filters['relevanceThreshold'],
                min: 50,
                max: 95,
                divisions: 9,
                onChanged: (value) {
                  setState(() {
                    _filters['relevanceThreshold'] = value;
                  });
                },
              ),
            ),
            const Text('95%'),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterChip(
    BuildContext context,
    String label,
    bool isSelected,
    VoidCallback onTap,
  ) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primary : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color:
                isSelected
                    ? AppTheme.primary
                    : theme.colorScheme.outline.withAlpha(77),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: isSelected ? Colors.white : theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  void _toggleListFilter(String filterKey, String value) {
    setState(() {
      final list = _filters[filterKey] as List<String>;
      if (list.contains(value)) {
        list.remove(value);
      } else {
        list.add(value);
      }
    });
  }

  void _clearAllFilters() {
    setState(() {
      _filters = {
        'jurisdictions': <String>[],
        'caseTypes': <String>[],
        'courts': <String>[],
        'dateRange': 'all',
        'relevanceThreshold': 70.0,
      };
    });
  }

  void _applyFilters() {
    widget.onFiltersApplied(_filters);
    Navigator.pop(context);
  }

  int _getActiveFilterCount() {
    int count = 0;
    if ((_filters['jurisdictions'] as List).isNotEmpty) count++;
    if ((_filters['caseTypes'] as List).isNotEmpty) count++;
    if ((_filters['courts'] as List).isNotEmpty) count++;
    if (_filters['dateRange'] != 'all') count++;
    if (_filters['relevanceThreshold'] != 70.0) count++;
    return count;
  }
}
