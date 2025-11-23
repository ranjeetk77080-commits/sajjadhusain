import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sajjadhusain/presentation/ai_legal_assistant/ai_legal_assistant.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/feature_card_widget.dart';
import './widgets/quick_stats_widget.dart';
import './widgets/recent_activity_card_widget.dart';

/// Home Dashboard Screen
/// Provides centralized access to all LegalTech features
class HomeDashboard extends StatefulWidget {
  const HomeDashboard({super.key});

  @override
  State<HomeDashboard> createState() => _HomeDashboardState();
}

class _HomeDashboardState extends State<HomeDashboard> {
  bool _isRefreshing = false;
  final ScrollController _scrollController = ScrollController();

  // Mock data for dashboard
  final List<Map<String, dynamic>> _featureCards = [
    {
      "title": "Recent Cases",
      "subtitle": "5 active cases",
      "icon": "folder_open",
      "color": AppTheme.primaryLight,
      "backgroundColor": AppTheme.primaryLight,
      "route": "/followed-cases",
      "badge": "5",
    },
    {
      "title": "Latest Legal News",
      "subtitle": "12 new articles today",
      "icon": "article",
      "color": AppTheme.successLight,
      "backgroundColor": AppTheme.successLight,
      "route": "/legal-news-feed",
      "badge": "12",
    },
    {
      "title": "Quick Judgment Search",
      "subtitle": "Search case law database",
      "icon": "search",
      "color": AppTheme.accentLight,
      "backgroundColor": AppTheme.accentLight,
      "route": "/judgment-search",
    },
    {
      "title": "AI Legal Assistant",
      "subtitle": "Get instant legal insights",
      "icon": "psychology",
      "color": Color(0xFF9333EA),
      "backgroundColor": Color(0xFF9333EA),
      "route": "/ai-legal-assistant",
    },
    {
      "title": "Upcoming Court Dates",
      "subtitle": "3 hearings this week",
      "icon": "event",
      "color": AppTheme.warningLight,
      "backgroundColor": AppTheme.warningLight,
      "route": "/cause-list",
      "badge": "3",
    },
  ];

  final List<Map<String, dynamic>> _recentActivities = [
    {
      "title": "State v. Johnson",
      "subtitle": "Criminal Appeal - Status Updated",
      "timestamp": "2 hours ago",
      "icon": "gavel",
      "color": AppTheme.primaryLight,
      "route": "/followed-cases",
    },
    {
      "title": "Supreme Court Ruling",
      "subtitle": "New precedent on digital privacy",
      "timestamp": "5 hours ago",
      "icon": "article",
      "color": AppTheme.successLight,
      "route": "/legal-news-feed",
    },
    {
      "title": "Contract Law Course",
      "subtitle": "Module 3 completed - 75% progress",
      "timestamp": "1 day ago",
      "icon": "school",
      "color": Color(0xFF9333EA),
      "route": "/home-dashboard",
    },
  ];

  final List<Map<String, dynamic>> _quickStats = [
    {
      "label": "Active Cases",
      "value": "5",
      "icon": "folder",
      "color": AppTheme.primaryLight,
    },
    {
      "label": "Saved Judgments",
      "value": "23",
      "icon": "bookmark",
      "color": AppTheme.accentLight,
    },
    {
      "label": "Course Progress",
      "value": "75%",
      "icon": "school",
      "color": AppTheme.successLight,
    },
  ];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isRefreshing = true;
    });

    // Simulate refresh with haptic feedback
    HapticFeedback.mediumImpact();

    // Simulate data refresh
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _isRefreshing = false;
      });
      HapticFeedback.lightImpact();
    }
  }

  void _navigateToRoute(String route) {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, route);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CustomAppBar(
        variant: CustomAppBarVariant.large,
        title: 'Good Morning, Counselor',
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: true,
              label: const Text('3'),
              child: CustomIconWidget(
                iconName: 'notifications',
                color: colorScheme.onSurface,
                size: 6.w,
              ),
            ),
            onPressed: () {
              HapticFeedback.lightImpact();
              // Navigate to notifications
            },
            tooltip: 'Notifications',
          ),
          SizedBox(width: 2.w),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            // Quick Stats Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Quick Overview',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: _quickStats.map((stat) {
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: _quickStats.last == stat ? 0 : 2.w,
                            ),
                            child: QuickStatsWidget(
                              label: stat["label"] as String,
                              value: stat["value"] as String,
                              iconName: stat["icon"] as String,
                              color: stat["color"] as Color,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),

            // Feature Cards Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
                child: Text(
                  'Quick Access',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final card = _featureCards[index];
                    return Padding(
                      padding: EdgeInsets.only(bottom: 2.h),
                      child: FeatureCardWidget(
                        title: card["title"] as String,
                        subtitle: card["subtitle"] as String,
                        iconName: card["icon"] as String,
                        iconColor: card["color"] as Color,
                        backgroundColor: card["backgroundColor"] as Color,
                        badgeText: card["badge"] as String?,
                        onTap: () => _navigateToRoute(card["route"] as String),
                      ),
                    );
                  },
                  childCount: _featureCards.length,
                ),
              ),
            ),

            // Recent Activity Section
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Activity',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        // View all activity
                      },
                      child: Text(
                        'View All',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final activity = _recentActivities[index];
                  return RecentActivityCardWidget(
                    title: activity["title"] as String,
                    subtitle: activity["subtitle"] as String,
                    timestamp: activity["timestamp"] as String,
                    iconName: activity["icon"] as String,
                    iconColor: activity["color"] as Color,
                    onTap: () => _navigateToRoute(activity["route"] as String),
                  );
                },
                childCount: _recentActivities.length,
              ),
            ),

            // Bottom spacing
            SliverToBoxAdapter(
              child: SizedBox(height: 10.h),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/home-dashboard',
        onNavigate: (route) {
          if (route != '/home-dashboard') {
            _navigateToRoute(route);
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          HapticFeedback.mediumImpact();
          _navigateToRoute('/judgment-search');
        },
        icon: CustomIconWidget(
          iconName: 'search',
          color: Colors.white,
          size: 5.w,
        ),
        label: Text(
          'Quick Search',
          style: theme.textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: colorScheme.primary,
      ),
    );
  }
  
  PreferredSizeWidget? CustomAppBar({required variant, required String title, required List<Widget> actions}) {}
}
