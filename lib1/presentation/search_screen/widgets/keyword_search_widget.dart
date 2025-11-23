import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class KeywordSearchWidget extends StatelessWidget {
  final bool isLoading;

  const KeywordSearchWidget({super.key, this.isLoading = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Search suggestions
          if (!isLoading) ...[
            Text(
              'Popular Legal Terms',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children:
                  [
                    'Contract Law',
                    'Employment Rights',
                    'Data Privacy',
                    'Corporate Governance',
                    'Intellectual Property',
                    'Civil Procedure',
                  ].map((term) => _buildSuggestionChip(context, term)).toList(),
            ),
            const SizedBox(height: 24),

            // Trending searches
            Text(
              'Trending Searches',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 12),
            ...[
              'Healthcare law updates 2025',
              'Remote work legal framework',
              'AI governance regulations',
            ].map((trend) => _buildTrendingItem(context, trend)),
          ] else ...[
            // Loading state
            _buildLoadingChips(),
          ],
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(BuildContext context, String term) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: () {
        // Handle suggestion tap
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: theme.colorScheme.outline.withAlpha(77)),
        ),
        child: Text(
          term,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: theme.colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingItem(BuildContext context, String trend) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        onTap: () {
          // Handle trending search tap
        },
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(Icons.trending_up, size: 18, color: AppTheme.success),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  trend,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
              ),
              Icon(
                Icons.north_east,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingChips() {
    return Column(
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(
            6,
            (index) => Container(
              width: 80 + (index * 20).toDouble(),
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        ...List.generate(
          3,
          (index) => Container(
            margin: const EdgeInsets.only(bottom: 8),
            height: 40,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ],
    );
  }
}
