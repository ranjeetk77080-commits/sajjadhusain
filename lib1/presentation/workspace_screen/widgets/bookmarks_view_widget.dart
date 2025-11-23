import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../theme/app_theme.dart';

class BookmarksViewWidget extends StatelessWidget {
  final List<Map<String, dynamic>> bookmarks;
  final bool isGridView;
  final bool isSelectionMode;
  final List<String> selectedItems;
  final String searchQuery;
  final String sortBy;
  final Function(String) onItemTap;
  final Function(String, bool) onItemSelected;

  const BookmarksViewWidget({
    super.key,
    required this.bookmarks,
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
    final filteredBookmarks = _filterAndSortBookmarks();

    if (filteredBookmarks.isEmpty) {
      return _buildEmptyState(context);
    }

    return isGridView
        ? _buildGridView(context, filteredBookmarks)
        : _buildListView(context, filteredBookmarks);
  }

  List<Map<String, dynamic>> _filterAndSortBookmarks() {
    var filtered =
        bookmarks.where((bookmark) {
          if (searchQuery.isEmpty) return true;

          final title = bookmark['title'].toString().toLowerCase();
          final category = bookmark['category'].toString().toLowerCase();
          final tags =
              (bookmark['tags'] as List<String>).join(' ').toLowerCase();
          final query = searchQuery.toLowerCase();

          return title.contains(query) ||
              category.contains(query) ||
              tags.contains(query);
        }).toList();

    // Sort bookmarks
    switch (sortBy) {
      case 'alphabetical':
        filtered.sort(
          (a, b) => a['title'].toString().compareTo(b['title'].toString()),
        );
        break;
      case 'date':
        filtered.sort(
          (a, b) => DateTime.parse(
            b['saveDate'],
          ).compareTo(DateTime.parse(a['saveDate'])),
        );
        break;
      case 'category':
        filtered.sort(
          (a, b) =>
              a['category'].toString().compareTo(b['category'].toString()),
        );
        break;
      case 'jurisdiction':
        filtered.sort(
          (a, b) => a['jurisdiction'].toString().compareTo(
            b['jurisdiction'].toString(),
          ),
        );
        break;
      case 'recent':
      default:
        filtered.sort(
          (a, b) => DateTime.parse(
            b['saveDate'],
          ).compareTo(DateTime.parse(a['saveDate'])),
        );
        break;
    }

    return filtered;
  }

  Widget _buildGridView(
    BuildContext context,
    List<Map<String, dynamic>> filteredBookmarks,
  ) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.75,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: filteredBookmarks.length,
      itemBuilder: (context, index) {
        final bookmark = filteredBookmarks[index];
        return _buildBookmarkGridCard(context, bookmark);
      },
    );
  }

  Widget _buildListView(
    BuildContext context,
    List<Map<String, dynamic>> filteredBookmarks,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: filteredBookmarks.length,
      itemBuilder: (context, index) {
        final bookmark = filteredBookmarks[index];
        return _buildBookmarkListCard(context, bookmark);
      },
    );
  }

  Widget _buildBookmarkGridCard(
    BuildContext context,
    Map<String, dynamic> bookmark,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedItems.contains(bookmark['id']);

    return InkWell(
      onTap:
          isSelectionMode
              ? () => onItemSelected(bookmark['id'], !isSelected)
              : () => onItemTap(bookmark['id']),
      onLongPress:
          !isSelectionMode ? () => onItemSelected(bookmark['id'], true) : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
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
            // Thumbnail
            Container(
              height: 120,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(11),
                ),
                color: theme.colorScheme.surface,
              ),
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(11),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: bookmark['thumbnail'],
                      width: double.infinity,
                      height: 120,
                      fit: BoxFit.cover,
                      placeholder:
                          (context, url) => Container(
                            color: theme.colorScheme.surface,
                            child: Center(
                              child: Icon(
                                Icons.description,
                                color: theme.colorScheme.onSurfaceVariant,
                                size: 32,
                              ),
                            ),
                          ),
                      errorWidget:
                          (context, url, error) => Container(
                            color: theme.colorScheme.surface,
                            child: Center(
                              child: Icon(
                                Icons.description,
                                color: theme.colorScheme.onSurfaceVariant,
                                size: 32,
                              ),
                            ),
                          ),
                    ),
                  ),

                  // Selection indicator
                  if (isSelectionMode)
                    Positioned(
                      top: 8,
                      right: 8,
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

                  // Reading progress
                  if (bookmark['readingProgress'] > 0)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: LinearProgressIndicator(
                        value: bookmark['readingProgress'] / 100.0,
                        backgroundColor: Colors.transparent,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppTheme.primary,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bookmark['title'],
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withAlpha(26),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        bookmark['category'],
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primary,
                        ),
                      ),
                    ),

                    const Spacer(),

                    Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 12,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            _formatDate(bookmark['saveDate']),
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                        if (bookmark['isShared'])
                          Icon(Icons.people, size: 12, color: AppTheme.success),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookmarkListCard(
    BuildContext context,
    Map<String, dynamic> bookmark,
  ) {
    final theme = Theme.of(context);
    final isSelected = selectedItems.contains(bookmark['id']);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap:
            isSelectionMode
                ? () => onItemSelected(bookmark['id'], !isSelected)
                : () => onItemTap(bookmark['id']),
        onLongPress:
            !isSelectionMode
                ? () => onItemSelected(bookmark['id'], true)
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
                  margin: const EdgeInsets.only(right: 12),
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

              // Thumbnail
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: bookmark['thumbnail'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  placeholder:
                      (context, url) => Container(
                        width: 60,
                        height: 60,
                        color: theme.colorScheme.surface,
                        child: Center(
                          child: Icon(
                            Icons.description,
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 24,
                          ),
                        ),
                      ),
                  errorWidget:
                      (context, url, error) => Container(
                        width: 60,
                        height: 60,
                        color: theme.colorScheme.surface,
                        child: Center(
                          child: Icon(
                            Icons.description,
                            color: theme.colorScheme.onSurfaceVariant,
                            size: 24,
                          ),
                        ),
                      ),
                ),
              ),

              const SizedBox(width: 16),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      bookmark['title'],
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withAlpha(26),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            bookmark['category'],
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.primary,
                            ),
                          ),
                        ),

                        const SizedBox(width: 8),

                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            bookmark['jurisdiction'],
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Icon(
                          Icons.schedule,
                          size: 12,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          _formatDate(bookmark['saveDate']),
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),

                        if (bookmark['readingProgress'] > 0) ...[
                          const SizedBox(width: 12),
                          Text(
                            '${bookmark['readingProgress']}% read',
                            style: GoogleFonts.inter(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: AppTheme.success,
                            ),
                          ),
                        ],

                        const Spacer(),

                        if (bookmark['isShared'])
                          Row(
                            children: [
                              Icon(
                                Icons.people,
                                size: 14,
                                color: AppTheme.success,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${bookmark['collaborators'].length}',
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
              searchQuery.isNotEmpty
                  ? Icons.search_off
                  : Icons.bookmark_outline,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withAlpha(128),
            ),
            const SizedBox(height: 24),
            Text(
              searchQuery.isNotEmpty
                  ? 'No bookmarks found'
                  : 'No bookmarks yet',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              searchQuery.isNotEmpty
                  ? 'Try adjusting your search terms to find more bookmarks.'
                  : 'Start saving legal documents and cases to build your research library.',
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
