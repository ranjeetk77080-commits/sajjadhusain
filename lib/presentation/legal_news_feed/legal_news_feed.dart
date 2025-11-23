import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:sajjadhusain/presentation/ai_legal_assistant/ai_legal_assistant.dart';
import 'package:sajjadhusain/presentation/cause_list/widgets/filter_bottom_sheet_widget.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
 import './widgets/filter_chip_widget.dart';
import './widgets/news_card_widget.dart';
import './widgets/skeleton_card_widget.dart';

/// Legal News Feed screen with real-time updates and advanced filtering
class LegalNewsFeed extends StatefulWidget {
  const LegalNewsFeed({super.key});

  @override
  State<LegalNewsFeed> createState() => _LegalNewsFeedState();
}

class _LegalNewsFeedState extends State<LegalNewsFeed> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isSearchMode = false;
  String _searchQuery = '';

  final Set<String> _bookmarkedArticles = {};
  Map<String, dynamic> _activeFilters = {
    'categories': <String>[],
    'dateRange': 'all',
    'jurisdiction': <String>[],
    'sources': <String>[],
  };

  List<Map<String, dynamic>> _newsArticles = [];
  List<Map<String, dynamic>> _filteredArticles = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _loadInitialData() {
    setState(() {
      _isLoading = true;
    });

    // Simulate network delay
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _newsArticles = _getMockNewsData();
          _filteredArticles = List.from(_newsArticles);
          _isLoading = false;
        });
      }
    });
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingMore && _filteredArticles.length < 50) {
        _loadMoreArticles();
      }
    }
  }

  void _loadMoreArticles() {
    setState(() {
      _isLoadingMore = true;
    });

    Future.delayed(const Duration(milliseconds: 1000), () {
      if (mounted) {
        setState(() {
          final moreArticles = _getMockNewsData(offset: _newsArticles.length);
          _newsArticles.addAll(moreArticles);
          _applyFilters();
          _isLoadingMore = false;
        });
      }
    });
  }

  Future<void> _refreshNews() async {
    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 1200));
    if (mounted) {
      setState(() {
        _newsArticles = _getMockNewsData();
        _applyFilters();
      });
    }
  }

  void _applyFilters() {
    setState(() {
      _filteredArticles = _newsArticles.where((article) {
        // Category filter
        final categories = _activeFilters['categories'] as List<String>;
        if (categories.isNotEmpty) {
          final articleCategories = article['categories'] as List<String>;
          if (!categories.any((cat) => articleCategories.contains(cat))) {
            return false;
          }
        }

        // Date range filter
        final dateRange = _activeFilters['dateRange'] as String;
        if (dateRange != 'all') {
          final timestamp = article['publishedDate'] as DateTime;
          final now = DateTime.now();
          switch (dateRange) {
            case 'today':
              if (!_isSameDay(timestamp, now)) return false;
              break;
            case 'week':
              if (now.difference(timestamp).inDays > 7) return false;
              break;
            case 'month':
              if (now.difference(timestamp).inDays > 30) return false;
              break;
            case 'year':
              if (now.difference(timestamp).inDays > 365) return false;
              break;
          }
        }

        // Jurisdiction filter
        final jurisdictions = _activeFilters['jurisdiction'] as List<String>;
        if (jurisdictions.isNotEmpty) {
          if (!jurisdictions.contains(article['jurisdiction'])) {
            return false;
          }
        }

        // Source filter
        final sources = _activeFilters['sources'] as List<String>;
        if (sources.isNotEmpty) {
          if (!sources.contains(article['source'])) {
            return false;
          }
        }

        // Search filter
        if (_searchQuery.isNotEmpty) {
          final query = _searchQuery.toLowerCase();
          final headline = (article['headline'] as String).toLowerCase();
          final excerpt = (article['excerpt'] as String).toLowerCase();
          if (!headline.contains(query) && !excerpt.contains(query)) {
            return false;
          }
        }

        return true;
      }).toList();
    });
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  void _toggleBookmark(String articleId) {
    HapticFeedback.lightImpact();
    setState(() {
      if (_bookmarkedArticles.contains(articleId)) {
        _bookmarkedArticles.remove(articleId);
      } else {
        _bookmarkedArticles.add(articleId);
      }
    });
  }

  void _shareArticle(Map<String, dynamic> article) {
    HapticFeedback.lightImpact();
    // Share functionality would be implemented here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing: ${article['headline']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _openArticle(Map<String, dynamic> article) {
    HapticFeedback.lightImpact();
    // Navigate to article reader view
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening: ${article['headline']}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showFilterSheet() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => FilterBottomSheetWidget(
          currentFilters: _activeFilters,
          onApplyFilters: (filters) {
            setState(() {
              _activeFilters = filters;
              _applyFilters();
            });
          }, selectedFilter: '', onFilterChanged: (String value) {  },
        ),
      ),
    );
  }

  void _removeFilter(String filterType, [String? value]) {
    HapticFeedback.lightImpact();
    setState(() {
      if (filterType == 'categories' && value != null) {
        (_activeFilters['categories'] as List<String>).remove(value);
      } else if (filterType == 'dateRange') {
        _activeFilters['dateRange'] = 'all';
      } else if (filterType == 'jurisdiction' && value != null) {
        (_activeFilters['jurisdiction'] as List<String>).remove(value);
      } else if (filterType == 'sources' && value != null) {
        (_activeFilters['sources'] as List<String>).remove(value);
      }
      _applyFilters();
    });
  }

  int _getActiveFilterCount() {
    int count = 0;
    count += (_activeFilters['categories'] as List<String>).length;
    if (_activeFilters['dateRange'] != 'all') count++;
    count += (_activeFilters['jurisdiction'] as List<String>).length;
    count += (_activeFilters['sources'] as List<String>).length;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: _isSearchMode
          ? CustomAppBar(
              variant: CustomAppBarVariant.search,
              searchController: _searchController,
              searchHint: 'Search legal news...',
              onSearchChanged: (query) {
                setState(() {
                  _searchQuery = query;
                  _applyFilters();
                });
              },
              onSearchSubmitted: (query) {
                setState(() {
                  _searchQuery = query;
                  _applyFilters();
                });
              },
              leading: IconButton(
                icon: CustomIconWidget(
                  iconName: 'arrow_back',
                  color: colorScheme.onSurface,
                  size: 6.w,
                ),
                onPressed: () {
                  setState(() {
                    _isSearchMode = false;
                    _searchQuery = '';
                    _searchController.clear();
                    _applyFilters();
                  });
                },
              ),
            )
          : _LegalNewsFeedState(
            ),
      body: Column(
        children: [
          if (_getActiveFilterCount() > 0)
            _buildActiveFiltersBar(theme, colorScheme),
          Expanded(
            child: _isLoading
                ? _buildLoadingState()
                : _filteredArticles.isEmpty
                    ? _buildEmptyState(theme, colorScheme)
                    : _buildNewsList(theme, colorScheme),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/legal-news-feed',
        onNavigate: (route) {
          if (route != '/legal-news-feed') {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }

  Widget _buildActiveFiltersBar(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      height: 6.h,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: colorScheme.outline.withValues(alpha: 0.2),
            width: 1,
          ),
        ),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ..._buildFilterChips(),
          if (_getActiveFilterCount() > 0)
            TextButton.icon(
              onPressed: () {
                HapticFeedback.lightImpact();
                setState(() {
                  _activeFilters = {
                    'categories': <String>[],
                    'dateRange': 'all',
                    'jurisdiction': <String>[],
                    'sources': <String>[],
                  };
                  _applyFilters();
                });
              },
              icon: CustomIconWidget(
                iconName: 'clear_all',
                color: colorScheme.error,
                size: 4.w,
              ),
              label: Text(
                'Clear All',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.error,
                ),
              ),
            ),
        ],
      ),
    );
  }

  List<Widget> _buildFilterChips() {
    final chips = <Widget>[];

    // Category chips
    for (final category in _activeFilters['categories'] as List<String>) {
      chips.add(
        FilterChipWidget(
          label: category,
          count: 0,
          onRemove: () => _removeFilter('categories', category),
        ),
      );
    }

    // Date range chip
    if (_activeFilters['dateRange'] != 'all') {
      final dateRangeLabels = {
        'today': 'Today',
        'week': 'This Week',
        'month': 'This Month',
        'year': 'This Year',
      };
      chips.add(
        FilterChipWidget(
          label: dateRangeLabels[_activeFilters['dateRange']] ?? '',
          count: 0,
          onRemove: () => _removeFilter('dateRange'),
        ),
      );
    }

    // Jurisdiction chips
    for (final jurisdiction in _activeFilters['jurisdiction'] as List<String>) {
      chips.add(
        FilterChipWidget(
          label: jurisdiction,
          count: 0,
          onRemove: () => _removeFilter('jurisdiction', jurisdiction),
        ),
      );
    }

    // Source chips
    for (final source in _activeFilters['sources'] as List<String>) {
      chips.add(
        FilterChipWidget(
          label: source,
          count: 0,
          onRemove: () => _removeFilter('sources', source),
        ),
      );
    }

    return chips;
  }

  Widget _buildLoadingState() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => const SkeletonCardWidget(),
    );
  }

  Widget _buildEmptyState(ThemeData theme, ColorScheme colorScheme) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomIconWidget(
            iconName: 'article',
            color: colorScheme.onSurface.withValues(alpha: 0.3),
            size: 20.w,
          ),
          SizedBox(height: 2.h),
          Text(
            'No news articles found',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Try adjusting your filters or search query',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.5),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 3.h),
          ElevatedButton.icon(
            onPressed: _refreshNews,
            icon: CustomIconWidget(
              iconName: 'refresh',
              color: colorScheme.onPrimary,
              size: 5.w,
            ),
            label: const Text('Refresh News'),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsList(ThemeData theme, ColorScheme colorScheme) {
    return RefreshIndicator(
      onRefresh: _refreshNews,
      color: colorScheme.primary,
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: _filteredArticles.length + (_isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == _filteredArticles.length) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final article = _filteredArticles[index];
          final articleId = article['id'] as String;

          return Slidable(
            key: ValueKey(articleId),
            endActionPane: ActionPane(
              motion: const ScrollMotion(),
              children: [
                SlidableAction(
                  onPressed: (context) => _toggleBookmark(articleId),
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  icon: Icons.bookmark,
                  label: 'Bookmark',
                ),
                SlidableAction(
                  onPressed: (context) => _shareArticle(article),
                  backgroundColor: colorScheme.secondary,
                  foregroundColor: colorScheme.onSecondary,
                  icon: Icons.share,
                  label: 'Share',
                ),
                SlidableAction(
                  onPressed: (context) {
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Added to Read Later'),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  backgroundColor: colorScheme.tertiary,
                  foregroundColor: colorScheme.onTertiary,
                  icon: Icons.watch_later,
                  label: 'Later',
                ),
              ],
            ),
            child: NewsCardWidget(
              article: article,
              isBookmarked: _bookmarkedArticles.contains(articleId),
              onTap: () => _openArticle(article),
              onBookmark: () => _toggleBookmark(articleId),
              onShare: () => _shareArticle(article),
              onReadLater: () {
                HapticFeedback.lightImpact();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Added to Read Later'),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  List<Map<String, dynamic>> _getMockNewsData({int offset = 0}) {
    final baseArticles = [
      {
        'id': 'news_${offset + 1}',
        'source': 'Bar & Bench',
        'headline': 'Supreme Court Upholds Right to Privacy in Digital Age',
        'excerpt':
            'In a landmark judgment, the Supreme Court has reinforced the fundamental right to privacy, extending its scope to cover digital communications and data protection in the modern era.',
        'categories': ['Supreme Court', 'Constitutional'],
        'jurisdiction': 'Supreme Court',
        'timestamp': '2 hours ago',
        'publishedDate': DateTime.now().subtract(const Duration(hours: 2)),
        'readTime': 5,
      },
      {
        'id': 'news_${offset + 2}',
        'source': 'LiveLaw',
        'headline': 'New Corporate Governance Norms Announced by SEBI',
        'excerpt':
            'The Securities and Exchange Board of India has introduced comprehensive corporate governance guidelines aimed at enhancing transparency and accountability in listed companies.',
        'categories': ['Corporate Law'],
        'jurisdiction': 'High Courts',
        'timestamp': '4 hours ago',
        'publishedDate': DateTime.now().subtract(const Duration(hours: 4)),
        'readTime': 7,
      },
      {
        'id': 'news_${offset + 3}',
        'source': 'The Leaflet',
        'headline':
            'High Court Grants Bail in High-Profile Money Laundering Case',
        'excerpt':
            'The Delhi High Court has granted bail to a prominent businessman in a money laundering case, citing lack of prima facie evidence and prolonged incarceration without trial.',
        'categories': ['Criminal', 'High Courts'],
        'jurisdiction': 'High Courts',
        'timestamp': '6 hours ago',
        'publishedDate': DateTime.now().subtract(const Duration(hours: 6)),
        'readTime': 6,
      },
      {
        'id': 'news_${offset + 4}',
        'source': 'SCC Online',
        'headline': 'GST Council Approves Rate Rationalization Measures',
        'excerpt':
            'The GST Council has approved a series of rate rationalization measures affecting multiple sectors, with changes expected to be implemented from next quarter.',
        'categories': ['Tax Law'],
        'jurisdiction': 'Supreme Court',
        'timestamp': '8 hours ago',
        'publishedDate': DateTime.now().subtract(const Duration(hours: 8)),
        'readTime': 8,
      },
      {
        'id': 'news_${offset + 5}',
        'source': 'Manupatra',
        'headline': 'Labor Law Reforms: New Code on Social Security Notified',
        'excerpt':
            'The government has notified the Code on Social Security, consolidating nine central labor laws and extending social security benefits to gig and platform workers.',
        'categories': ['Labor Law'],
        'jurisdiction': 'District Courts',
        'timestamp': '12 hours ago',
        'publishedDate': DateTime.now().subtract(const Duration(hours: 12)),
        'readTime': 9,
      },
      {
        'id': 'news_${offset + 6}',
        'source': 'Bar & Bench',
        'headline':
            'Patent Office Issues Guidelines on AI-Generated Inventions',
        'excerpt':
            'The Indian Patent Office has released comprehensive guidelines addressing the patentability of AI-generated inventions and the role of artificial intelligence in innovation.',
        'categories': ['IPR'],
        'jurisdiction': 'Tribunals',
        'timestamp': '1 day ago',
        'publishedDate': DateTime.now().subtract(const Duration(days: 1)),
        'readTime': 10,
      },
      {
        'id': 'news_${offset + 7}',
        'source': 'LiveLaw',
        'headline': 'Supreme Court Clarifies Arbitration Award Enforcement',
        'excerpt':
            'The apex court has provided crucial clarifications on the enforcement of foreign arbitration awards, streamlining the process for international commercial disputes.',
        'categories': ['Supreme Court', 'Civil'],
        'jurisdiction': 'Supreme Court',
        'timestamp': '1 day ago',
        'publishedDate': DateTime.now().subtract(const Duration(days: 1)),
        'readTime': 7,
      },
      {
        'id': 'news_${offset + 8}',
        'source': 'The Leaflet',
        'headline':
            'Environmental Clearance Norms Tightened for Infrastructure Projects',
        'excerpt':
            'The Ministry of Environment has introduced stricter environmental clearance norms for large infrastructure projects, emphasizing sustainable development practices.',
        'categories': ['Constitutional'],
        'jurisdiction': 'High Courts',
        'timestamp': '2 days ago',
        'publishedDate': DateTime.now().subtract(const Duration(days: 2)),
        'readTime': 6,
      },
    ];

    return baseArticles;
  }
  
  CustomAppBar({required variant, required TextEditingController searchController, required String searchHint, required Null Function(dynamic query) onSearchChanged, required Null Function(dynamic query) onSearchSubmitted, required IconButton leading}) {}
}
