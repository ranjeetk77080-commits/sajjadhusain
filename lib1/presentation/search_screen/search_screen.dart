import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../routes/routes.dart';

import '../../core/app_export.dart';
 import '../../theme/app_theme.dart';
import 'widgets/advanced_filters_sheet_widget.dart';
import 'widgets/keyword_search_widget.dart';
import 'widgets/recent_searches_widget.dart';
import 'widgets/search_header_widget.dart';
import 'widgets/search_mode_tabs_widget.dart';
import 'widgets/search_results_widget.dart';
import 'widgets/semantic_search_widget.dart';
import 'widgets/advanced_filters_sheet_widget.dart';
import 'widgets/keyword_search_widget.dart';
import 'widgets/recent_searches_widget.dart';
import 'widgets/search_header_widget.dart';
import 'widgets/search_mode_tabs_widget.dart';
import 'widgets/search_results_widget.dart';
import 'widgets/semantic_search_widget.dart';
import 'widgets/voice_search_widget.dart';

/// Search Screen providing comprehensive legal research capabilities
/// with dual search modes and advanced filtering optimized for mobile legal professionals
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _searchController;
  late FocusNode _searchFocusNode;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  bool _isSearchExpanded = false;
  bool _isFilterVisible = false;
  bool _isLoading = false;
  bool _isVoiceSearchActive = false;
  String _currentQuery = '';
  int _selectedTabIndex = 0;
  List<String> _recentSearches = [];
  List<Map<String, dynamic>> _searchResults = [];
  Map<String, dynamic> _activeFilters = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _tabController.addListener(_handleTabChange);
    _searchFocusNode.addListener(_handleSearchFocusChange);
    _loadRecentSearches();
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _searchFocusNode.removeListener(_handleSearchFocusChange);
    _tabController.dispose();
    _searchController.dispose();
    _searchFocusNode.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    if (mounted) {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
      HapticFeedback.lightImpact();
    }
  }

  void _handleSearchFocusChange() {
    if (mounted) {
      setState(() {
        _isSearchExpanded = _searchFocusNode.hasFocus;
      });
      if (_isSearchExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    }
  }

  void _loadRecentSearches() {
    // Mock recent searches - in real app, load from local storage
    _recentSearches = [
      'Data privacy in healthcare',
      'Contract breach remedies',
      'Employment law updates 2025',
      'Corporate governance',
      'Intellectual property rights',
    ];
  }

  void _performSearch(String query) async {
    if (query.trim().isEmpty) return;

    setState(() {
      _isLoading = true;
      _currentQuery = query;
    });

    HapticFeedback.mediumImpact();

    // Add to recent searches
    if (!_recentSearches.contains(query)) {
      _recentSearches.insert(0, query);
      if (_recentSearches.length > 10) {
        _recentSearches.removeLast();
      }
    }

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) {
      setState(() {
        _isLoading = false;
        _searchResults = _generateMockResults(query);
      });
    }
  }

  List<Map<String, dynamic>> _generateMockResults(String query) {
    // Mock search results based on search mode
    final isSemanticSearch = _selectedTabIndex == 1;

    return List.generate(
      12,
      (index) => {
        'id': 'result_${index + 1}',
        'title':
            isSemanticSearch
                ? 'AI-Analyzed Case: ${query.split(' ').first.toUpperCase()} v. Legal Corp ${index + 1}'
                : 'Supreme Court Ruling on ${query.split(' ').first.toUpperCase()} Case ${index + 1}',
        'court': index % 2 == 0 ? 'Supreme Court' : 'High Court',
        'date': '2025-${(index % 12 + 1).toString().padLeft(2, '0')}-15',
        'relevanceScore': (95 - index * 3).clamp(70, 95),
        'snippet':
            isSemanticSearch
                ? 'AI analysis reveals key legal precedents regarding ${query.toLowerCase()}. This case demonstrates significant implications for future rulings...'
                : 'The court held that ${query.toLowerCase()} constitutes a fundamental legal principle. Key findings include statutory interpretation and precedential value...',
        'jurisdiction': ['Federal', 'State', 'Constitutional'][index % 3],
        'category':
            [
              'Civil Rights',
              'Corporate Law',
              'Criminal Law',
              'Family Law',
            ][index % 4],
        'isBookmarked': index % 4 == 0,
      },
    );
  }

  void _toggleFilters() {
    setState(() {
      _isFilterVisible = !_isFilterVisible;
    });
    HapticFeedback.lightImpact();

    if (_isFilterVisible) {
      _showAdvancedFilters();
    }
  }

  void _showAdvancedFilters() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => AdvancedFiltersSheetWidget(
            currentFilters: _activeFilters,
            onFiltersApplied: _applyFilters,
          ),
    );
  }

  void _applyFilters(Map<String, dynamic> filters) {
    setState(() {
      _activeFilters = filters;
    });

    if (_currentQuery.isNotEmpty) {
      _performSearch(_currentQuery);
    }
  }

  void _startVoiceSearch() {
    setState(() {
      _isVoiceSearchActive = true;
    });
    HapticFeedback.mediumImpact();

    // Simulate voice recognition
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        const mockVoiceQuery = 'Contract law precedents';
        _searchController.text = mockVoiceQuery;
        setState(() {
          _isVoiceSearchActive = false;
        });
        _performSearch(mockVoiceQuery);
      }
    });
  }

  void _clearRecentSearches() {
    setState(() {
      _recentSearches.clear();
    });
    HapticFeedback.lightImpact();
  }

  Future<void> _refreshResults() async {
    HapticFeedback.mediumImpact();
    if (_currentQuery.isNotEmpty) {
      await Future.delayed(const Duration(milliseconds: 800));
      _performSearch(_currentQuery);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasResults = _searchResults.isNotEmpty;
    final showEmptyState = _currentQuery.isEmpty && _recentSearches.isEmpty;
    final showRecentSearches =
        _currentQuery.isEmpty && _recentSearches.isNotEmpty;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Search Header with expandable search bar
            SearchHeaderWidget(
              controller: _searchController,
              focusNode: _searchFocusNode,
              isExpanded: _isSearchExpanded,
              isFilterVisible: _isFilterVisible,
              activeFiltersCount: _activeFilters.length,
              onSearchSubmitted: _performSearch,
              onFilterToggle: _toggleFilters,
              onVoiceSearch: _startVoiceSearch,
              isVoiceActive: _isVoiceSearchActive,
            ),

            // Search Mode Tabs
            if (_isSearchExpanded || hasResults)
              SearchModeTabsWidget(
                controller: _tabController,
                selectedIndex: _selectedTabIndex,
              ),

            // Main Content Area
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshResults,
                color: AppTheme.primary,
                child: _buildMainContent(
                  theme,
                  hasResults,
                  showEmptyState,
                  showRecentSearches,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(
    ThemeData theme,
    bool hasResults,
    bool showEmptyState,
    bool showRecentSearches,
  ) {
    if (_isLoading) {
      return _buildLoadingState(theme);
    }

    if (showEmptyState) {
      return _buildEmptyState(theme);
    }

    if (showRecentSearches) {
      return RecentSearchesWidget(
        recentSearches: _recentSearches,
        onSearchTap: (query) {
          _searchController.text = query;
          _performSearch(query);
        },
        onClearAll: _clearRecentSearches,
      );
    }

    if (hasResults) {
      return SearchResultsWidget(
        results: _searchResults,
        isSemanticMode: _selectedTabIndex == 1,
        activeFilters: _activeFilters,
        onResultTap: _navigateToArticle,
        onBookmarkToggle: _toggleBookmark,
        onLoadMore: _loadMoreResults,
      );
    }

    return _buildNoResultsState(theme);
  }

  Widget _buildLoadingState(ThemeData theme) {
    return Column(
      children: [
        // Search input area based on mode
        if (_selectedTabIndex == 0)
          const KeywordSearchWidget(isLoading: true)
        else
          const SemanticSearchWidget(isLoading: true),

        // Loading results
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 6,
            itemBuilder:
                (context, index) => Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  height: 120,
                  decoration: BoxDecoration(
                    color: theme.cardColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(color: AppTheme.primary),
                  ),
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.search,
                size: 64,
                color: theme.colorScheme.onSurfaceVariant.withAlpha(128),
              ),
              const SizedBox(height: 24),
              Text(
                'Comprehensive Legal Research',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: theme.colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Search through thousands of legal documents, cases, and precedents using our advanced search capabilities.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildFeatureTip(context, Icons.keyboard, 'Keyword\nSearch'),
                  const SizedBox(width: 24),
                  _buildFeatureTip(
                    context,
                    Icons.psychology,
                    'AI Semantic\nSearch',
                  ),
                  const SizedBox(width: 24),
                  _buildFeatureTip(context, Icons.mic, 'Voice\nSearch'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureTip(BuildContext context, IconData icon, String label) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppTheme.primary.withAlpha(26),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildNoResultsState(ThemeData theme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.search_off,
              size: 64,
              color: theme.colorScheme.onSurfaceVariant.withAlpha(128),
            ),
            const SizedBox(height: 24),
            Text(
              'No Results Found',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: theme.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Try adjusting your search terms or filters to find more relevant results.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _currentQuery = '';
                  _searchResults.clear();
                  _activeFilters.clear();
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('Clear Search'),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToArticle(String resultId) {
    Navigator.pushNamed(context, AppRoutes.articleDetail, arguments: resultId);
  }

  void _toggleBookmark(String resultId) {
    final resultIndex = _searchResults.indexWhere((r) => r['id'] == resultId);
    if (resultIndex != -1) {
      setState(() {
        _searchResults[resultIndex]['isBookmarked'] =
            !_searchResults[resultIndex]['isBookmarked'];
      });
      HapticFeedback.lightImpact();
    }
  }

  void _loadMoreResults() async {
    // Simulate loading more results
    await Future.delayed(const Duration(milliseconds: 800));

    final moreResults = List.generate(
      6,
      (index) => {
        'id': 'result_${_searchResults.length + index + 1}',
        'title': 'Additional Case Result ${_searchResults.length + index + 1}',
        'court': index % 2 == 0 ? 'Appeal Court' : 'District Court',
        'date': '2024-${((index + 1) % 12 + 1).toString().padLeft(2, '0')}-15',
        'relevanceScore': (85 - index * 2).clamp(60, 85),
        'snippet':
            'Additional legal precedent and case analysis relevant to your search query...',
        'jurisdiction': ['Federal', 'State', 'Local'][index % 3],
        'category':
            ['Commercial Law', 'Tax Law', 'Environmental Law'][index % 3],
        'isBookmarked': false,
      },
    );

    if (mounted) {
      setState(() {
        _searchResults.addAll(moreResults);
      });
    }
  }
}
