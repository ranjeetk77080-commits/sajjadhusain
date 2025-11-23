import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class AnnotationsViewWidget extends StatelessWidget {
  final List<Map<String, dynamic>> annotations;
  final bool isSelectionMode;
  final List<String> selectedItems;
  final String searchQuery;
  final String sortBy;
  final Function(String) onItemTap;
  final Function(String, bool) onItemSelected;

  const AnnotationsViewWidget({
    super.key,
    required this.annotations,
    required this.isSelectionMode,
    required this.selectedItems,
    required this.searchQuery,
    required this.sortBy,
    required this.onItemTap,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final filteredAnnotations = _filterAndSortAnnotations();

    if (filteredAnnotations.isEmpty) {
      return _buildEmptyState(context);
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: filteredAnnotations.length,
      itemBuilder: (context, index) {
        final annotation = filteredAnnotations[index];
        return _buildAnnotationCard(context, annotation);
      },
    );
  }

  List<Map<String, dynamic>> _filterAndSortAnnotations() {
    var filtered =
        annotations.where((annotation) {
          if (searchQuery.isEmpty) return true;

          final text = annotation['text'].toString().toLowerCase();
          final caseTitle = annotation['caseTitle'].toString().toLowerCase();
          final tags =
              (annotation['tags'] as List<String>).join(' ').toLowerCase();
          final query = searchQuery.toLowerCase();

          return text.contains(query) ||
              caseTitle.contains(query) ||
              tags.contains(query);
        }).toList();

    // Sort annotations
    switch (sortBy) {
      case 'alphabetical':
        filtered.sort(
          (a, b) =>
              a['caseTitle'].toString().compareTo(b['caseTitle'].toString()),
        );
        break;
      case 'date':
        filtered.sort(
          (a, b) => DateTime.parse(
            b['createdDate'],
          ).compareTo(DateTime.parse(a['createdDate'])),
        );
        break;
      case 'recent':
      default:
        filtered.sort(
          (a, b) => DateTime.parse(
            b['createdDate'],
          ).compareTo(DateTime.parse(a['createdDate'])),
        );
        break;
    }

    return filtered;
  }

  Widget _buildAnnotationCard(
    BuildContext context,
    Map<String, dynamic> annotation,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedItems.contains(annotation['id']);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap:
            isSelectionMode
                ? () => onItemSelected(annotation['id'], !isSelected)
                : () => onItemTap(annotation['id']),
        onLongPress:
            !isSelectionMode
                ? () => onItemSelected(annotation['id'], true)
                : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color:
                  isSelected
                      ? AppTheme.primary
                      : theme.colorScheme.outline.withAlpha(26),
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with selection and type
              Row(
                children: [
                  if (isSelectionMode)
                    Container(
                      width: 24,
                      height: 24,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color:
                            isSelected ? AppTheme.primary : Colors.transparent,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color:
                              isSelected ? AppTheme.primary : AppTheme.border,
                          width: 2,
                        ),
                      ),
                      child:
                          isSelected
                              ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              )
                              : null,
                    ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: _getAnnotationTypeColor(
                        annotation['type'],
                      ).withAlpha(26),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _getAnnotationTypeIcon(annotation['type']),
                          size: 14,
                          color: _getAnnotationTypeColor(annotation['type']),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _getAnnotationTypeLabel(annotation['type']),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _getAnnotationTypeColor(annotation['type']),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Spacer(),

                  if (annotation['isShared'])
                    Icon(Icons.people, size: 16, color: AppTheme.success),
                ],
              ),

              const SizedBox(height: 12),

              // Case information
              Row(
                children: [
                  Expanded(
                    child: Text(
                      annotation['caseTitle'],
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Page ${annotation['page']}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: theme.colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              Text(
                annotation['caseCitation'],
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: theme.colorScheme.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 12),

              // Annotation text with color bar
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 4,
                    height: 40,
                    decoration: BoxDecoration(
                      color: _getColorFromName(annotation['color']),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      annotation['text'],
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: theme.colorScheme.onSurface,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Tags
              if (annotation['tags'] != null &&
                  (annotation['tags'] as List).isNotEmpty)
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children:
                      (annotation['tags'] as List<String>)
                          .take(3)
                          .map(
                            (tag) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: theme.colorScheme.outline.withAlpha(
                                    77,
                                  ),
                                ),
                              ),
                              child: Text(
                                tag,
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                ),

              const SizedBox(height: 8),

              // Date
              Row(
                children: [
                  Icon(
                    Icons.schedule,
                    size: 12,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDate(annotation['createdDate']),
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              searchQuery.isNotEmpty
                  ? Icons.search_off
                  : Icons.note_alt_outlined,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withAlpha(128),
            ),
            const SizedBox(height: 24),
            Text(
              searchQuery.isNotEmpty
                  ? 'No annotations found'
                  : 'No annotations yet',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              searchQuery.isNotEmpty
                  ? 'Try adjusting your search terms to find more annotations.'
                  : 'Start highlighting and taking notes while reading legal documents.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  IconData _getAnnotationTypeIcon(String type) {
    switch (type) {
      case 'highlight':
        return Icons.highlight;
      case 'note':
        return Icons.note;
      case 'bookmark':
        return Icons.bookmark;
      default:
        return Icons.note;
    }
  }

  String _getAnnotationTypeLabel(String type) {
    switch (type) {
      case 'highlight':
        return 'Highlight';
      case 'note':
        return 'Note';
      case 'bookmark':
        return 'Bookmark';
      default:
        return 'Annotation';
    }
  }

  Color _getAnnotationTypeColor(String type) {
    switch (type) {
      case 'highlight':
        return AppTheme.warning;
      case 'note':
        return AppTheme.primary;
      case 'bookmark':
        return AppTheme.success;
      default:
        return AppTheme.secondary;
    }
  }

  Color _getColorFromName(String colorName) {
    switch (colorName) {
      case 'yellow':
        return Colors.yellow.shade600;
      case 'blue':
        return Colors.blue.shade600;
      case 'green':
        return Colors.green.shade600;
      case 'pink':
        return Colors.pink.shade600;
      default:
        return AppTheme.primary;
    }
  }

  String _formatDate(String dateString) {
    final date = DateTime.parse(dateString);
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays == 0) {
      return 'Today';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }
}
