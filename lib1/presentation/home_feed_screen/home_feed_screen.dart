import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import 'widgets/active_filters_widget.dart';
import 'widgets/empty_state_widget.dart';
import 'widgets/filter_bottom_sheet_widget.dart';
import 'widgets/legal_news_card_widget.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/skeleton_card_widget.dart';

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({Key? key}) : super(key: key);

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen>
    with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final RefreshIndicator _refreshIndicatorKey = RefreshIndicator(
    onRefresh: () async {},
    child: Container(),
  );

  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _isSearchVisible = false;
  String _searchQuery = '';
  List<String> _selectedJurisdictions = [];
  List<String> _selectedSubjects = [];
  int _currentPage = 1;
  int _selectedTabIndex = 0;

  late TabController _tabController;

  // Mock data for legal news
  final List<Map<String, dynamic>> _allArticles = [
    {
      "id": 1,
      "title":
          "Supreme Court Upholds Right to Privacy in Digital Age Landmark Judgment",
      "summary":
          "The Supreme Court has delivered a groundbreaking judgment reinforcing the fundamental right to privacy in the digital era, establishing new precedents for data protection and surveillance laws across India.",
      "court": "Supreme Court",
      "publishedAt": "2025-10-12T18:30:00Z",
      "judges": [
        "Justice Ramesh Kumar",
        "Justice Priya Sharma",
        "Justice Vikram Singh"
      ],
      "advocates": ["Senior Advocate Rajesh Mehta", "Advocate Sunita Patel"],
      "topics": ["Constitutional Law", "Privacy Rights", "Digital Rights"],
      "category": "Constitutional",
      "isBookmarked": false,
    },
    {
      "id": 2,
      "title":
          "High Court Rules on Corporate Governance Standards in Banking Sector",
      "summary":
          "Delhi High Court has set new benchmarks for corporate governance in the banking sector, mandating stricter compliance measures and transparency requirements for financial institutions.",
      "court": "High Court",
      "publishedAt": "2025-10-12T16:45:00Z",
      "judges": ["Justice Anita Desai", "Justice Rohit Gupta"],
      "advocates": ["Advocate Kavita Singh", "Senior Advocate Arun Jaitley"],
      "topics": ["Corporate Law", "Banking Law", "Governance"],
      "category": "Corporate",
      "isBookmarked": true,
    },
    {
      "id": 3,
      "title":
          "District Court Establishes New Precedent in Property Dispute Resolution",
      "summary":
          "Mumbai District Court has established a new legal precedent in property dispute resolution, streamlining the process for inheritance and ownership transfer cases.",
      "court": "District Court",
      "publishedAt": "2025-10-12T14:20:00Z",
      "judges": ["Justice Meera Nair"],
      "advocates": ["Advocate Ravi Kumar", "Advocate Deepika Sharma"],
      "topics": ["Property Law", "Civil Law", "Inheritance"],
      "category": "Civil",
      "isBookmarked": false,
    },
    {
      "id": 4,
      "title":
          "Criminal Law Amendment: Supreme Court Clarifies Bail Provisions",
      "summary":
          "The Supreme Court has provided crucial clarifications on bail provisions under the new criminal law amendments, ensuring fair and expeditious justice delivery.",
      "court": "Supreme Court",
      "publishedAt": "2025-10-12T12:15:00Z",
      "judges": ["Justice Sanjay Patel", "Justice Rekha Agarwal"],
      "advocates": [
        "Senior Advocate Harish Salve",
        "Advocate Prashant Bhushan"
      ],
      "topics": ["Criminal Law", "Bail Provisions", "Justice Reform"],
      "category": "Criminal",
      "isBookmarked": false,
    },
    {
      "id": 5,
      "title": "Labor Court Verdict on Gig Economy Worker Rights and Benefits",
      "summary":
          "Industrial Tribunal has delivered a significant verdict on gig economy worker rights, establishing new standards for benefits and social security coverage.",
      "court": "Tribunal",
      "publishedAt": "2025-10-12T10:30:00Z",
      "judges": ["Justice Amit Sharma"],
      "advocates": ["Advocate Neha Gupta", "Senior Advocate Kapil Sibal"],
      "topics": ["Labor Law", "Gig Economy", "Worker Rights"],
      "category": "Labor",
      "isBookmarked": true,
    },
    {
      "id": 6,
      "title": "Tax Law: High Court Rules on GST Implementation Challenges",
      "summary":
          "Bombay High Court has addressed key challenges in GST implementation, providing clarity on tax computation and compliance requirements for businesses.",
      "court": "High Court",
      "publishedAt": "2025-10-12T08:45:00Z",
      "judges": ["Justice Rajesh Bindal", "Justice Suresh Kumar"],
      "advocates": ["Advocate Mukesh Rohatgi", "Advocate Pinky Anand"],
      "topics": ["Tax Law", "GST", "Business Compliance"],
      "category": "Tax",
      "isBookmarked": false,
    },
  ];

  List<Map<String, dynamic>> _filteredArticles = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _filteredArticles = List.from(_allArticles);
    _scrollController.addListener(_onScroll);
    _loadInitialData();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!_isLoadingMore && _filteredArticles.length >= 6) {
        _loadMoreData();
      }
    }

    // Show/hide search bar based on scroll
    if (_scrollController.offset > 100 && !_isSearchVisible) {
      setState(() {
        _isSearchVisible = true;
      });
    } else if (_scrollController.offset <= 100 &&
        _isSearchVisible &&
        _searchQuery.isEmpty) {
      setState(() {
        _isSearchVisible = false;
      });
    }
  }

  Future<void> _loadInitialData() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 1500));

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _loadMoreData() async {
    setState(() {
      _isLoadingMore = true;
    });

    // Simulate loading more data
    await Future.delayed(const Duration(milliseconds: 1000));

    setState(() {
      _isLoadingMore = false;
      _currentPage++;
    });
  }

  Future<void> _refreshData() async {
    HapticFeedback.lightImpact();

    setState(() {
      _isLoading = true;
      _currentPage = 1;
    });

    // Simulate refresh
    await Future.delayed(const Duration(milliseconds: 1000));

    setState(() {
      _isLoading = false;
      _filteredArticles = List.from(_allArticles);
    });
  }

  void _onSearch(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredArticles = List.from(_allArticles);
      } else {
        _filteredArticles = _allArticles.where((article) {
          final title = (article["title"] as String).toLowerCase();
          final summary = (article["summary"] as String).toLowerCase();
          final topics = (article["topics"] as List).join(" ").toLowerCase();
          final searchLower = query.toLowerCase();

          return title.contains(searchLower) ||
              summary.contains(searchLower) ||
              topics.contains(searchLower);
        }).toList();
      }
    });
  }

  void _applyFilters(List<String> jurisdictions, List<String> subjects) {
    setState(() {
      _selectedJurisdictions = jurisdictions;
      _selectedSubjects = subjects;

      _filteredArticles = _allArticles.where((article) {
        bool matchesJurisdiction =
            jurisdictions.isEmpty || jurisdictions.contains(article["court"]);

        bool matchesSubject = subjects.isEmpty ||
            (article["topics"] as List)
                .any((topic) => subjects.contains(topic));

        return matchesJurisdiction && matchesSubject;
      }).toList();
    });
  }

  void _removeFilter(String filter) {
    setState(() {
      _selectedJurisdictions.remove(filter);
      _selectedSubjects.remove(filter);
      _applyFilters(_selectedJurisdictions, _selectedSubjects);
    });
  }

  void _clearAllFilters() {
    setState(() {
      _selectedJurisdictions.clear();
      _selectedSubjects.clear();
      _filteredArticles = List.from(_allArticles);
    });
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        selectedJurisdictions: _selectedJurisdictions,
        selectedSubjects: _selectedSubjects,
        onFiltersApplied: _applyFilters,
      ),
    );
  }

  void _onArticleTap(Map<String, dynamic> article) {
    Navigator.pushNamed(context, '/article-detail-screen');
  }

  void _onBookmark(Map<String, dynamic> article) {
    setState(() {
      article["isBookmarked"] = !(article["isBookmarked"] as bool);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          article["isBookmarked"]
              ? "Article bookmarked successfully"
              : "Article removed from bookmarks",
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onShare(Map<String, dynamic> article) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Article shared successfully"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _onReadLater(Map<String, dynamic> article) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Article added to read later"),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            if (_isSearchVisible)
              SearchBarWidget(
                onSearch: _onSearch,
                onClear: () => _onSearch(''),
                isVisible: _isSearchVisible,
              ),
            _buildTabBar(),
            ActiveFiltersWidget(
              activeFilters: [..._selectedJurisdictions, ..._selectedSubjects],
              onFilterRemoved: _removeFilter,
              onClearAll: _clearAllFilters,
            ),
            Expanded(
              child: _buildBody(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
      floatingActionButton: _buildFilterFAB(),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.border,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          const Spacer(),
          IconButton(
            onPressed: () {
              // Handle notifications
            },
            icon: Stack(
              children: [
                CustomIconWidget(
                  iconName: 'notifications',
                  color: AppTheme.textPrimary,
                  size: 24,
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppTheme.accent,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        border: Border(
          bottom: BorderSide(
            color: AppTheme.border,
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        tabs: const [
          Tab(text: "All"),
          Tab(text: "Supreme Court"),
          Tab(text: "High Courts"),
          Tab(text: "Recent"),
        ],
        labelColor: AppTheme.lightTheme.colorScheme.primary,
        unselectedLabelColor: AppTheme.textSecondary,
        indicatorColor: AppTheme.lightTheme.colorScheme.primary,
        labelStyle: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle:
            AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }

  Widget _buildBody() {
    return TabBarView(
      controller: _tabController,
      children: [
        _buildFeedContent(),
        _buildFeedContent(courtFilter: "Supreme Court"),
        _buildFeedContent(courtFilter: "High Court"),
        _buildFeedContent(sortByRecent: true),
      ],
    );
  }

  Widget _buildFeedContent({String? courtFilter, bool sortByRecent = false}) {
    List<Map<String, dynamic>> articles = _filteredArticles;

    if (courtFilter != null) {
      articles = articles
          .where((article) => (article["court"] as String) == courtFilter)
          .toList();
    }

    if (sortByRecent) {
      articles.sort((a, b) => DateTime.parse(b["publishedAt"] as String)
          .compareTo(DateTime.parse(a["publishedAt"] as String)));
    }

    if (_isLoading) {
      return ListView.builder(
        itemCount: 6,
        itemBuilder: (context, index) => const SkeletonCardWidget(),
      );
    }

    if (articles.isEmpty) {
      return EmptyStateWidget(
        title: _searchQuery.isNotEmpty
            ? "No Results Found"
            : "No Articles Available",
        subtitle: _searchQuery.isNotEmpty
            ? "Try adjusting your search terms or filters to find relevant legal content."
            : "Pull down to refresh and check for new legal updates and judgments.",
        iconName: _searchQuery.isNotEmpty ? 'search_off' : 'article',
        onRefresh: _refreshData,
        actionText: "Refresh Feed",
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshData,
      child: ListView.builder(
        controller: _scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: articles.length + (_isLoadingMore ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == articles.length) {
            return const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            );
          }

          final article = articles[index];
          return LegalNewsCardWidget(
            article: article,
            onTap: () => _onArticleTap(article),
            onBookmark: () => _onBookmark(article),
            onShare: () => _onShare(article),
            onReadLater: () => _onReadLater(article),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 0,
      selectedItemColor: AppTheme.lightTheme.colorScheme.primary,
      unselectedItemColor: AppTheme.textSecondary,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      elevation: 8,
      items: [
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'home',
            color: AppTheme.lightTheme.colorScheme.primary,
            size: 24,
          ),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'search',
            color: AppTheme.textSecondary,
            size: 24,
          ),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'work',
            color: AppTheme.textSecondary,
            size: 24,
          ),
          label: 'Workspace',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'person',
            color: AppTheme.textSecondary,
            size: 24,
          ),
          label: 'Profile',
        ),
      ],
      onTap: (index) {
        // Handle navigation
        switch (index) {
          case 0:
            // Already on home
            break;
          case 1:
            setState(() {
              _isSearchVisible = !_isSearchVisible;
            });
            break;
          case 2:
            // Navigate to workspace
            break;
          case 3:
            // Navigate to profile
            break;
        }
      },
    );
  }

  Widget _buildFilterFAB() {
    return FloatingActionButton(
      onPressed: _showFilterBottomSheet,
      backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      child: CustomIconWidget(
        iconName: 'filter_list',
        color: Colors.white,
        size: 24,
      ),
    );
  }
}
