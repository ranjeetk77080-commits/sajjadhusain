import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

/// Search result card with swipe actions
class SearchResultCard extends StatelessWidget {
  final Map<String, dynamic> caseData;
  final VoidCallback onTap;
  final VoidCallback onDownload;
  final VoidCallback onBookmark;
  final VoidCallback onShare;
  final VoidCallback onAddToCase;

  const SearchResultCard({
    super.key,
    required this.caseData,
    required this.onTap,
    required this.onDownload,
    required this.onBookmark,
    required this.onShare,
    required this.onAddToCase,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Slidable(
      key: ValueKey(caseData['id']),
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        children: [
          SlidableAction(
            onPressed: (_) {
              HapticFeedback.lightImpact();
              onDownload();
            },
            backgroundColor: colorScheme.tertiary,
            foregroundColor: colorScheme.onTertiary,
            icon: Icons.download,
            label: 'Download',
          ),
          SlidableAction(
            onPressed: (_) {
              HapticFeedback.lightImpact();
              onBookmark();
            },
            backgroundColor: colorScheme.secondary,
            foregroundColor: colorScheme.onSecondary,
            icon: Icons.bookmark_border,
            label: 'Bookmark',
          ),
          SlidableAction(
            onPressed: (_) {
              HapticFeedback.lightImpact();
              onShare();
            },
            backgroundColor: AppTheme.successLight,
            foregroundColor: Colors.white,
            icon: Icons.share,
            label: 'Share',
          ),
          SlidableAction(
            onPressed: (_) {
              HapticFeedback.lightImpact();
              onAddToCase();
            },
            backgroundColor: colorScheme.primary,
            foregroundColor: colorScheme.onPrimary,
            icon: Icons.folder_open,
            label: 'Add',
          ),
        ],
      ),
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
        child: InkWell(
          onTap: onTap,
          onLongPress: () => _showContextMenu(context),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: EdgeInsets.all(3.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        caseData['title'] as String,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        color: _getRelevanceColor(
                            caseData['relevanceScore'] as int, colorScheme),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${caseData['relevanceScore']}%',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'account_balance',
                      size: 14,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                    SizedBox(width: 1.w),
                    Expanded(
                      child: Text(
                        caseData['court'] as String,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.8),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    CustomIconWidget(
                      iconName: 'calendar_today',
                      size: 14,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                    SizedBox(width: 1.w),
                    Text(
                      caseData['date'] as String,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurface.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Text(
                  caseData['keyPoints'] as String,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 1.h),
                Wrap(
                  spacing: 1.w,
                  runSpacing: 0.5.h,
                  children: (caseData['tags'] as List<String>).map((tag) {
                    return Container(
                      padding: EdgeInsets.symmetric(
                          horizontal: 2.w, vertical: 0.5.h),
                      decoration: BoxDecoration(
                        color: colorScheme.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        tag,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurface.withValues(alpha: 0.7),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getRelevanceColor(int score, ColorScheme colorScheme) {
    if (score >= 80) return AppTheme.successLight;
    if (score >= 60) return colorScheme.tertiary;
    return AppTheme.warningLight;
  }

  void _showContextMenu(BuildContext context) {
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.content_copy),
              title: const Text('Copy Citation'),
              onTap: () {
                Navigator.pop(context);
                _copyCitation(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email Summary'),
              onTap: () {
                Navigator.pop(context);
                _emailSummary(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.note_add),
              title: const Text('Add Notes'),
              onTap: () {
                Navigator.pop(context);
                _addNotes(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _copyCitation(BuildContext context) {
    Clipboard.setData(ClipboardData(text: caseData['citation'] as String));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Citation copied to clipboard')),
    );
  }

  void _emailSummary(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Email summary feature coming soon')),
    );
  }

  void _addNotes(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Notes'),
        content: TextField(
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Enter your notes here...',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notes saved successfully')),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
