import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_bottom_bar.dart';

/// Individual news card widget with swipe actions and category tags
class NewsCardWidget extends StatelessWidget {
  final Map<String, dynamic> article;
  final VoidCallback onTap;
  final VoidCallback onBookmark;
  final VoidCallback onShare;
  final VoidCallback onReadLater;
  final bool isBookmarked;

  const NewsCardWidget({
    super.key,
    required this.article,
    required this.onTap,
    required this.onBookmark,
    required this.onShare,
    required this.onReadLater,
    this.isBookmarked = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          HapticFeedback.lightImpact();
          onTap();
        },
        onLongPress: () {
          HapticFeedback.mediumImpact();
          _showContextMenu(context);
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(3.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(theme, colorScheme),
              SizedBox(height: 1.h),
              _buildTitle(theme),
              SizedBox(height: 0.5.h),
              _buildExcerpt(theme),
              SizedBox(height: 1.h),
              _buildCategoryTags(theme, colorScheme),
              SizedBox(height: 1.h),
              _buildFooter(theme, colorScheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(ThemeData theme, ColorScheme colorScheme) {
    return Row(
      children: [
        Container(
          width: 8.w,
          height: 8.w,
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomIconWidget(
            iconName: 'article',
            color: colorScheme.primary,
            size: 4.w,
          ),
        ),
        SizedBox(width: 2.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article['source'] as String,
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colorScheme.primary,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                article['timestamp'] as String,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
        ),
        IconButton(
          icon: CustomIconWidget(
            iconName: isBookmarked ? 'bookmark' : 'bookmark_border',
            color: isBookmarked
                ? colorScheme.primary
                : colorScheme.onSurface.withValues(alpha: 0.6),
            size: 5.w,
          ),
          onPressed: () {
            HapticFeedback.lightImpact();
            onBookmark();
          },
          tooltip: isBookmarked ? 'Remove bookmark' : 'Add bookmark',
        ),
      ],
    );
  }

  Widget _buildTitle(ThemeData theme) {
    return Text(
      article['headline'] as String,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w600,
        height: 1.3,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildExcerpt(ThemeData theme) {
    return Text(
      article['excerpt'] as String,
      style: theme.textTheme.bodyMedium?.copyWith(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
        height: 1.4,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildCategoryTags(ThemeData theme, ColorScheme colorScheme) {
    final categories = article['categories'] as List<String>;
    final categoryColors = _getCategoryColors(colorScheme);

    return Wrap(
      spacing: 2.w,
      runSpacing: 1.h,
      children: categories.take(3).map((category) {
        final color = categoryColors[category] ?? colorScheme.secondary;
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(
              color: color.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Text(
            category,
            style: theme.textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFooter(ThemeData theme, ColorScheme colorScheme) {
    return Row(
      children: [
        CustomIconWidget(
          iconName: 'schedule',
          color: colorScheme.onSurface.withValues(alpha: 0.6),
          size: 3.5.w,
        ),
        SizedBox(width: 1.w),
        Text(
          '${article['readTime']} min read',
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        const Spacer(),
        TextButton.icon(
          onPressed: () {
            HapticFeedback.lightImpact();
            onShare();
          },
          icon: CustomIconWidget(
            iconName: 'share',
            color: colorScheme.primary,
            size: 4.w,
          ),
          label: Text(
            'Share',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }

  Map<String, Color> _getCategoryColors(ColorScheme colorScheme) {
    return {
      'Supreme Court': const Color(0xFF1B365D),
      'Corporate Law': const Color(0xFF3182CE),
      'Criminal': const Color(0xFFE53E3E),
      'Constitutional': const Color(0xFF38A169),
      'Tax Law': const Color(0xFFD69E2E),
      'Civil': const Color(0xFF4A5568),
      'Labor Law': const Color(0xFF805AD5),
      'IPR': const Color(0xFFED8936),
    };
  }

  void _showContextMenu(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    showModalBottomSheet(
      context: context,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 10.w,
              height: 0.5.h,
              margin: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: colorScheme.onSurface.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'bookmark_add',
                color: colorScheme.primary,
                size: 6.w,
              ),
              title: Text(
                'Save to Collections',
                style: theme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                HapticFeedback.lightImpact();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'share',
                color: colorScheme.primary,
                size: 6.w,
              ),
              title: Text(
                'Share with Notes',
                style: theme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                HapticFeedback.lightImpact();
                onShare();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'check_circle_outline',
                color: colorScheme.primary,
                size: 6.w,
              ),
              title: Text(
                'Mark as Read',
                style: theme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                HapticFeedback.lightImpact();
              },
            ),
            SizedBox(height: 1.h),
          ],
        ),
      ),
    );
  }
}
