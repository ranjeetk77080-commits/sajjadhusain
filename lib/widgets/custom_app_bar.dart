import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Navigation item configuration for the bottom navigation bar
class _NavigationItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final String route;

  const _NavigationItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.route,
  });
}

/// Custom bottom navigation bar for LegalTech application
/// Implements thumb-first optimization with primary legal workflows
/// positioned in the comfortable reach zone
class CustomBottomBar extends StatelessWidget {
  /// Current active route path
  final String currentRoute;

  /// Callback when navigation item is tapped
  final Function(String route)? onNavigate;

  const CustomBottomBar({
    super.key,
    required this.currentRoute,
    this.onNavigate,
  });

  /// Primary navigation items for legal professionals
  /// Organized by frequency of access and workflow importance
  static const List<_NavigationItem> _navigationItems = [
    _NavigationItem(
      label: 'Home',
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      route: '/home-dashboard',
    ),
    _NavigationItem(
      label: 'News',
      icon: Icons.article_outlined,
      activeIcon: Icons.article,
      route: '/legal-news-feed',
    ),
    _NavigationItem(
      label: 'Search',
      icon: Icons.search_outlined,
      activeIcon: Icons.search,
      route: '/judgment-search',
    ),
    _NavigationItem(
      label: 'Cases',
      icon: Icons.folder_outlined,
      activeIcon: Icons.folder,
      route: '/followed-cases',
    ),
    _NavigationItem(
      label: 'Profile',
      icon: Icons.person_outline,
      activeIcon: Icons.person,
      route: '/cause-list',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bottomNavTheme = theme.bottomNavigationBarTheme;

    // Find current index based on route
    final currentIndex = _navigationItems.indexWhere(
      (item) => item.route == currentRoute,
    );
    final selectedIndex = currentIndex != -1 ? currentIndex : 0;

    return Container(
      decoration: BoxDecoration(
        color: bottomNavTheme.backgroundColor ?? colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64, // Optimized for thumb reach
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(
              _navigationItems.length,
              (index) => _buildNavigationItem(
                context: context,
                item: _navigationItems[index],
                isSelected: index == selectedIndex,
                theme: theme,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Builds individual navigation item with touch optimization
  Widget _buildNavigationItem({
    required BuildContext context,
    required _NavigationItem item,
    required bool isSelected,
    required ThemeData theme,
  }) {
    final colorScheme = theme.colorScheme;
    final bottomNavTheme = theme.bottomNavigationBarTheme;

    final itemColor = isSelected
        ? (bottomNavTheme.selectedItemColor ?? colorScheme.primary)
        : (bottomNavTheme.unselectedItemColor ??
            colorScheme.onSurface.withValues(alpha: 0.6));

    final labelStyle = isSelected
        ? bottomNavTheme.selectedLabelStyle
        : bottomNavTheme.unselectedLabelStyle;

    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => _handleNavigation(context, item.route),
          splashColor: colorScheme.primary.withValues(alpha: 0.1),
          highlightColor: colorScheme.primary.withValues(alpha: 0.05),
          // Minimum touch target: 48dp for accessibility
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon with smooth transition
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (child, animation) {
                    return ScaleTransition(
                      scale: animation,
                      child: child,
                    );
                  },
                  child: Icon(
                    isSelected ? item.activeIcon : item.icon,
                    key: ValueKey(isSelected),
                    color: itemColor,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 4),
                // Label with fade transition
                AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  style: (labelStyle ?? theme.textTheme.labelSmall!).copyWith(
                    color: itemColor,
                    fontSize: 12,
                    fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                  ),
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Handles navigation with haptic feedback for important actions
  void _handleNavigation(BuildContext context, String route) {
    if (route == currentRoute) return;

    // Haptic feedback for professional interaction
    HapticFeedback.lightImpact();

    if (onNavigate != null) {
      onNavigate!(route);
    } else {
      // Default navigation behavior
      Navigator.pushNamed(context, route);
    }
  }
}
