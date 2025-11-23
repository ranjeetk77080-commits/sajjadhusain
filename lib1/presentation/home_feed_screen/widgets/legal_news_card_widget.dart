import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

class LegalNewsCardWidget extends StatelessWidget {
  final Map<String, dynamic> article;
  final VoidCallback? onTap;
  final VoidCallback? onBookmark;
  final VoidCallback? onShare;
  final VoidCallback? onReadLater;

  const LegalNewsCardWidget({
    Key? key,
    required this.article,
    this.onTap,
    this.onBookmark,
    this.onShare,
    this.onReadLater,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Slidable(
        endActionPane: ActionPane(
          motion: const ScrollMotion(),
          children: [
            SlidableAction(
              onPressed: (context) => onBookmark?.call(),
              backgroundColor: AppTheme.lightTheme.colorScheme.primary,
              foregroundColor: Colors.white,
              icon: Icons.bookmark_add,
              label: 'Bookmark',
              borderRadius: BorderRadius.circular(8),
            ),
            SlidableAction(
              onPressed: (context) => onShare?.call(),
              backgroundColor: AppTheme.success,
              foregroundColor: Colors.white,
              icon: Icons.share,
              label: 'Share',
              borderRadius: BorderRadius.circular(8),
            ),
            SlidableAction(
              onPressed: (context) => onReadLater?.call(),
              backgroundColor: AppTheme.warning,
              foregroundColor: Colors.white,
              icon: Icons.schedule,
              label: 'Later',
              borderRadius: BorderRadius.circular(8),
            ),
          ],
        ),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(12),
            child: Padding(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  SizedBox(height: 1.h),
                  _buildTitle(),
                  SizedBox(height: 1.h),
                  _buildSummary(),
                  SizedBox(height: 1.5.h),
                  _buildMetadata(),
                  SizedBox(height: 1.h),
                  _buildTopicsChips(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: _getCourtColor().withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: _getCourtColor(),
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomIconWidget(
                iconName: _getCourtIcon(),
                color: _getCourtColor(),
                size: 14,
              ),
              SizedBox(width: 1.w),
              Text(
                (article["court"] as String?) ?? "Court",
                style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                  color: _getCourtColor(),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const Spacer(),
        Text(
          _formatTimestamp((article["publishedAt"] as String?) ?? ""),
          style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
            color: AppTheme.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Text(
      (article["title"] as String?) ?? "Legal Case Title",
      style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.w700,
        height: 1.3,
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildSummary() {
    return Text(
      (article["summary"] as String?) ?? "Case summary not available",
      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
        color: AppTheme.textSecondary,
        height: 1.4,
      ),
      maxLines: 3,
      overflow: TextOverflow.ellipsis,
    );
  }

  Widget _buildMetadata() {
    final judges = (article["judges"] as List?)?.cast<String>() ?? [];
    final advocates = (article["advocates"] as List?)?.cast<String>() ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (judges.isNotEmpty) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomIconWidget(
                iconName: 'gavel',
                color: AppTheme.textSecondary,
                size: 14,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  "Judge(s): ${judges.take(2).join(', ')}${judges.length > 2 ? ' +${judges.length - 2} more' : ''}",
                  style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 0.5.h),
        ],
        if (advocates.isNotEmpty) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomIconWidget(
                iconName: 'person',
                color: AppTheme.textSecondary,
                size: 14,
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Text(
                  "Advocates: ${advocates.take(2).join(', ')}${advocates.length > 2 ? ' +${advocates.length - 2} more' : ''}",
                  style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                    color: AppTheme.textSecondary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildTopicsChips() {
    final topics = (article["topics"] as List?)?.cast<String>() ?? [];

    if (topics.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 2.w,
      runSpacing: 0.5.h,
      children: topics.take(3).map((topic) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppTheme.border,
              width: 1,
            ),
          ),
          child: Text(
            topic,
            style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
              color: AppTheme.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        );
      }).toList(),
    );
  }

  Color _getCourtColor() {
    final court = (article["court"] as String?) ?? "";
    switch (court.toLowerCase()) {
      case "supreme court":
        return AppTheme.accent;
      case "high court":
        return AppTheme.primary;
      case "district court":
        return AppTheme.success;
      default:
        return AppTheme.textSecondary;
    }
  }

  String _getCourtIcon() {
    final court = (article["court"] as String?) ?? "";
    switch (court.toLowerCase()) {
      case "supreme court":
        return "account_balance";
      case "high court":
        return "business";
      case "district court":
        return "location_city";
      default:
        return "gavel";
    }
  }

  String _formatTimestamp(String timestamp) {
    try {
      final dateTime = DateTime.parse(timestamp);
      final now = DateTime.now();
      final difference = now.difference(dateTime);

      if (difference.inDays > 0) {
        return "${difference.inDays}d ago";
      } else if (difference.inHours > 0) {
        return "${difference.inHours}h ago";
      } else if (difference.inMinutes > 0) {
        return "${difference.inMinutes}m ago";
      } else {
        return "Just now";
      }
    } catch (e) {
      return "Recently";
    }
  }
}
