import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_theme.dart';

class CollectionsViewWidget extends StatelessWidget {
  final List<Map<String, dynamic>> collections;
  final bool isGridView;
  final bool isSelectionMode;
  final List<String> selectedItems;
  final String searchQuery;
  final String sortBy;
  final Function(String) onItemTap;
  final Function(String, bool) onItemSelected;

  const CollectionsViewWidget({
    super.key,
    required this.collections,
    required this.isGridView,
    required this.isSelectionMode,
    required this.selectedItems,
    required this.searchQuery,
    required this.sortBy,
    required this.onItemTap,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    final filteredCollections = _filterAndSortCollections();

    if (filteredCollections.isEmpty) {
      return _buildEmptyState(context);
    }

    return isGridView
        ? _buildGridView(context, filteredCollections)
        : _buildListView(context, filteredCollections);
  }

  List<Map<String, dynamic>> _filterAndSortCollections() {
    var filtered =
        collections.where((collection) {
          if (searchQuery.isEmpty) return true;

          final name = collection['name'].toString().toLowerCase();
          final description =
              collection['description'].toString().toLowerCase();
          final tags =
              (collection['tags'] as List<String>).join(' ').toLowerCase();
          final query = searchQuery.toLowerCase();

          return name.contains(query) ||
              description.contains(query) ||
              tags.contains(query);
        }).toList();

    // Sort collections
    switch (sortBy) {
      case 'alphabetical':
        filtered.sort(
          (a, b) => a['name'].toString().compareTo(b['name'].toString()),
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
            b['updatedDate'],
          ).compareTo(DateTime.parse(a['updatedDate'])),
        );
        break;
    }

    return filtered;
  }

  Widget _buildGridView(
    BuildContext context,
    List<Map<String, dynamic>> filteredCollections,
  ) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: filteredCollections.length,
      itemBuilder: (context, index) {
        final collection = filteredCollections[index];
        return _buildCollectionGridCard(context, collection);
      },
    );
  }

  Widget _buildListView(
    BuildContext context,
    List<Map<String, dynamic>> filteredCollections,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: filteredCollections.length,
      itemBuilder: (context, index) {
        final collection = filteredCollections[index];
        return _buildCollectionListCard(context, collection);
      },
    );
  }

  Widget _buildCollectionGridCard(
    BuildContext context,
    Map<String, dynamic> collection,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedItems.contains(collection['id']);
    final collectionColor = _getColorFromName(collection['color']);

    return InkWell(
      onTap:
          isSelectionMode
              ? () => onItemSelected(collection['id'], !isSelected)
              : () => onItemTap(collection['id']),
      onLongPress:
          !isSelectionMode
              ? () => onItemSelected(collection['id'], true)
              : null,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              collectionColor.withAlpha(26),
              collectionColor.withAlpha(13),
            ],
          ),
          border: Border.all(
            color:
                isSelected ? AppTheme.primary : collectionColor.withAlpha(77),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Stack(
          children: [
            // Background pattern
            Positioned(
              top: -20,
              right: -20,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: collectionColor.withAlpha(26),
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Selection indicator
                  if (isSelectionMode)
                    Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primary : Colors.white,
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
                    ),

                  const SizedBox(height: 8),

                  // Collection icon
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: collectionColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.folder,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Collection name
                  Text(
                    collection['name'],
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: theme.colorScheme.onSurface,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 8),

                  // Item count
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: collectionColor.withAlpha(38),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${collection['itemCount']} items',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: collectionColor,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Footer
                  Row(
                    children: [
                      Text(
                        _formatDate(collection['updatedDate']),
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const Spacer(),
                      if (collection['isShared'])
                        Icon(Icons.people, size: 14, color: AppTheme.success),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCollectionListCard(
    BuildContext context,
    Map<String, dynamic> collection,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedItems.contains(collection['id']);
    final collectionColor = _getColorFromName(collection['color']);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap:
            isSelectionMode
                ? () => onItemSelected(collection['id'], !isSelected)
                : () => onItemTap(collection['id']),
        onLongPress:
            !isSelectionMode
                ? () => onItemSelected(collection['id'], true)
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
          child: Row(
            children: [
              // Selection checkbox
              if (isSelectionMode)
                Container(
                  width: 24,
                  height: 24,
                  margin: const EdgeInsets.only(right: 16),
                  decoration: BoxDecoration(
                    color: isSelected ? AppTheme.primary : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppTheme.primary : AppTheme.border,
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

              // Collection icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [collectionColor, collectionColor.withAlpha(204)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.folder, color: Colors.white, size: 28),
              ),

              const SizedBox(width: 16),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      collection['name'],
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    Text(
                      collection['description'],
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: theme.colorScheme.onSurfaceVariant,
                        height: 1.3,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: collectionColor.withAlpha(38),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${collection['itemCount']} items',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: collectionColor,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Icon(
                          Icons.schedule,
                          size: 12,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatDate(collection['updatedDate']),
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),

                        const Spacer(),

                        if (collection['isShared'])
                          Row(
                            children: [
                              Icon(
                                Icons.people,
                                size: 14,
                                color: AppTheme.success,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${collection['collaborators'].length}',
                                style: GoogleFonts.inter(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.success,
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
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
              searchQuery.isNotEmpty ? Icons.search_off : Icons.folder_outlined,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withAlpha(128),
            ),
            const SizedBox(height: 24),
            Text(
              searchQuery.isNotEmpty
                  ? 'No collections found'
                  : 'No collections yet',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              searchQuery.isNotEmpty
                  ? 'Try adjusting your search terms to find more collections.'
                  : 'Create themed research folders to organize your legal materials.',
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

  Color _getColorFromName(String colorName) {
    switch (colorName) {
      case 'blue':
        return Colors.blue.shade600;
      case 'green':
        return Colors.green.shade600;
      case 'purple':
        return Colors.purple.shade600;
      case 'orange':
        return Colors.orange.shade600;
      case 'red':
        return Colors.red.shade600;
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
