import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../routes/routes.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import 'widgets/annotations_view_widget.dart';
import 'widgets/bookmarks_view_widget.dart';
import 'widgets/collections_view_widget.dart';
import 'widgets/export_options_sheet_widget.dart';
import 'widgets/workspace_fab_widget.dart';
import 'widgets/workspace_header_widget.dart';
import 'widgets/workspace_search_widget.dart';
import 'widgets/workspace_tabs_widget.dart';
import 'widgets/annotations_view_widget.dart';
import 'widgets/bookmarks_view_widget.dart';
import 'widgets/collections_view_widget.dart';
import 'widgets/export_options_sheet_widget.dart';
import 'widgets/workspace_fab_widget.dart';
import 'widgets/workspace_header_widget.dart';
import 'widgets/workspace_search_widget.dart';
import 'widgets/workspace_tabs_widget.dart';

/// Workspace Screen serving as a personalized research hub organizing bookmarks,
/// annotations, and case collections with collaborative features for legal teams
class WorkspaceScreen extends StatefulWidget {
  const WorkspaceScreen({super.key});

  @override
  State<WorkspaceScreen> createState() => _WorkspaceScreenState();
}

class _WorkspaceScreenState extends State<WorkspaceScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  late AnimationController _fabAnimationController;
  late Animation<double> _fabScaleAnimation;
  late TextEditingController _searchController;

  int _selectedTabIndex = 0;
  bool _isSearchMode = false;
  bool _isSelectionMode = false;
  bool _isGridView = false;
  String _sortBy = 'recent';
  List<String> _selectedItems = [];
  String _searchQuery = '';

  // Mock data
  List<Map<String, dynamic>> _bookmarks = [];
  List<Map<String, dynamic>> _annotations = [];
  List<Map<String, dynamic>> _collections = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _fabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _fabScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fabAnimationController, curve: Curves.easeInOut),
    );
    _searchController = TextEditingController();

    _tabController.addListener(_handleTabChange);
    _loadWorkspaceData();
    _fabAnimationController.forward();
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabChange);
    _tabController.dispose();
    _fabAnimationController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _handleTabChange() {
    if (mounted) {
      setState(() {
        _selectedTabIndex = _tabController.index;
        _isSelectionMode = false;
        _selectedItems.clear();
      });
      HapticFeedback.lightImpact();
    }
  }

  void _loadWorkspaceData() {
    // Mock bookmarks data
    _bookmarks = List.generate(
      15,
      (index) => {
        'id': 'bookmark_${index + 1}',
        'title':
            'Supreme Court Case ${index + 1}: Constitutional Rights Analysis',
        'url': 'https://legal-database.com/case/${index + 1}',
        'thumbnail':
            'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?w=300&h=200&fit=crop',
        'saveDate':
            DateTime.now()
                .subtract(Duration(days: index * 2))
                .toIso8601String(),
        'category':
            [
              'Civil Rights',
              'Corporate Law',
              'Criminal Law',
              'Family Law',
            ][index % 4],
        'jurisdiction': ['Federal', 'State', 'Local'][index % 3],
        'tags': ['precedent', 'constitutional', 'rights', 'analysis'],
        'readingProgress': (index * 15) % 100,
        'isShared': index % 3 == 0,
        'collaborators': index % 3 == 0 ? ['Alice Johnson', 'Bob Smith'] : [],
      },
    );

    // Mock annotations data
    _annotations = List.generate(
      20,
      (index) => {
        'id': 'annotation_${index + 1}',
        'text':
            'Key legal precedent: This case establishes important principles for future interpretations of constitutional law...',
        'caseTitle': 'Legal Case ${index + 1}',
        'caseCitation': '2025 SC ${index + 100}',
        'page': index + 1,
        'type': ['highlight', 'note', 'bookmark'][index % 3],
        'color': ['yellow', 'blue', 'green', 'pink'][index % 4],
        'createdDate':
            DateTime.now().subtract(Duration(days: index)).toIso8601String(),
        'tags': ['important', 'precedent', 'analysis'],
        'isShared': index % 4 == 0,
      },
    );

    // Mock collections data
    _collections = List.generate(
      8,
      (index) => {
        'id': 'collection_${index + 1}',
        'name':
            [
              'Constitutional Law Research',
              'Corporate Mergers & Acquisitions',
              'Employment Rights Cases',
              'Intellectual Property Disputes',
            ][index % 4],
        'description':
            'Comprehensive collection of legal documents and cases related to ${['constitutional law', 'corporate law', 'employment law', 'IP law'][index % 4]}',
        'itemCount': 15 + (index * 3),
        'createdDate':
            DateTime.now()
                .subtract(Duration(days: index * 7))
                .toIso8601String(),
        'updatedDate':
            DateTime.now().subtract(Duration(days: index)).toIso8601String(),
        'color': ['blue', 'green', 'purple', 'orange', 'red'][index % 5],
        'isShared': index % 2 == 0,
        'collaborators':
            index % 2 == 0
                ? ['Team Member 1', 'Team Member 2', 'Team Member 3']
                : [],
        'tags': ['research', 'active', 'priority'],
        'thumbnail':
            'https://images.pexels.com/photos/5668772/pexels-photo-5668772.jpeg?w=300&h=200&auto=compress&cs=tinysrgb',
      },
    );
  }

  Future<void> _refreshWorkspace() async {
    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(milliseconds: 1200));
    _loadWorkspaceData();
    if (mounted) setState(() {});
  }

  void _toggleSearchMode() {
    setState(() {
      _isSearchMode = !_isSearchMode;
      if (!_isSearchMode) {
        _searchController.clear();
        _searchQuery = '';
      }
    });
    HapticFeedback.lightImpact();
  }

  void _toggleSelectionMode() {
    setState(() {
      _isSelectionMode = !_isSelectionMode;
      if (!_isSelectionMode) {
        _selectedItems.clear();
      }
    });
    HapticFeedback.mediumImpact();
  }

  void _toggleViewMode() {
    setState(() {
      _isGridView = !_isGridView;
    });
    HapticFeedback.lightImpact();
  }

  void _handleSortChange(String sortBy) {
    setState(() {
      _sortBy = sortBy;
    });
    HapticFeedback.lightImpact();
  }

  void _onItemSelected(String itemId, bool isSelected) {
    setState(() {
      if (isSelected) {
        _selectedItems.add(itemId);
      } else {
        _selectedItems.remove(itemId);
      }
    });
  }

  void _selectAll() {
    setState(() {
      switch (_selectedTabIndex) {
        case 0:
          _selectedItems = _bookmarks.map((b) => b['id'] as String).toList();
          break;
        case 1:
          _selectedItems = _annotations.map((a) => a['id'] as String).toList();
          break;
        case 2:
          _selectedItems = _collections.map((c) => c['id'] as String).toList();
          break;
      }
    });
    HapticFeedback.mediumImpact();
  }

  void _deleteSelected() async {
    if (_selectedItems.isEmpty) return;

    final result = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Items'),
            content: Text(
              'Are you sure you want to delete ${_selectedItems.length} item(s)?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                ),
                child: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
    );

    if (result == true) {
      setState(() {
        switch (_selectedTabIndex) {
          case 0:
            _bookmarks.removeWhere((b) => _selectedItems.contains(b['id']));
            break;
          case 1:
            _annotations.removeWhere((a) => _selectedItems.contains(a['id']));
            break;
          case 2:
            _collections.removeWhere((c) => _selectedItems.contains(c['id']));
            break;
        }
        _selectedItems.clear();
        _isSelectionMode = false;
      });
      HapticFeedback.mediumImpact();
    }
  }

  void _shareSelected() {
    if (_selectedItems.isEmpty) return;

    // Mock share functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Shared ${_selectedItems.length} item(s) with team'),
        backgroundColor: AppTheme.success,
      ),
    );

    setState(() {
      _selectedItems.clear();
      _isSelectionMode = false;
    });
    HapticFeedback.lightImpact();
  }

  void _exportSelected() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder:
          (context) => ExportOptionsSheetWidget(
            selectedCount: _selectedItems.length,
            onExportComplete: () {
              setState(() {
                _selectedItems.clear();
                _isSelectionMode = false;
              });
            },
          ),
    );
  }

  void _createNewItem() {
    switch (_selectedTabIndex) {
      case 0:
        _showCreateBookmarkDialog();
        break;
      case 1:
        _showCreateAnnotationDialog();
        break;
      case 2:
        _showCreateCollectionDialog();
        break;
    }
  }

  void _showCreateBookmarkDialog() {
    // Mock create bookmark dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create bookmark functionality')),
    );
  }

  void _showCreateAnnotationDialog() {
    // Mock create annotation dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create annotation functionality')),
    );
  }

  void _showCreateCollectionDialog() {
    // Mock create collection dialog
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Create collection functionality')),
    );
  }

  void _navigateToItem(String itemId, String type) {
    // Navigate to appropriate detail screen
    Navigator.pushNamed(
      context,
      AppRoutes.articleDetail,
      arguments: {'id': itemId, 'type': type},
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            WorkspaceHeaderWidget(
              isSearchMode: _isSearchMode,
              isSelectionMode: _isSelectionMode,
              selectedCount: _selectedItems.length,
              onToggleSearch: _toggleSearchMode,
              onToggleSelection: _toggleSelectionMode,
              onSelectAll: _selectAll,
              onDeleteSelected: _deleteSelected,
              onShareSelected: _shareSelected,
              onExportSelected: _exportSelected,
            ),

            // Search bar (when active)
            if (_isSearchMode)
              WorkspaceSearchWidget(
                controller: _searchController,
                onQueryChanged: (query) {
                  setState(() {
                    _searchQuery = query;
                  });
                },
              ),

            // Tabs
            WorkspaceTabsWidget(
              controller: _tabController,
              selectedIndex: _selectedTabIndex,
              isGridView: _isGridView,
              sortBy: _sortBy,
              onToggleView: _toggleViewMode,
              onSortChanged: _handleSortChange,
            ),

            // Content
            Expanded(
              child: RefreshIndicator(
                onRefresh: _refreshWorkspace,
                color: AppTheme.primary,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    // Bookmarks
                    BookmarksViewWidget(
                      bookmarks: _bookmarks,
                      isGridView: _isGridView,
                      isSelectionMode: _isSelectionMode,
                      selectedItems: _selectedItems,
                      searchQuery: _searchQuery,
                      sortBy: _sortBy,
                      onItemTap: (id) => _navigateToItem(id, 'bookmark'),
                      onItemSelected: _onItemSelected,
                    ),

                    // Annotations
                    AnnotationsViewWidget(
                      annotations: _annotations,
                      isSelectionMode: _isSelectionMode,
                      selectedItems: _selectedItems,
                      searchQuery: _searchQuery,
                      sortBy: _sortBy,
                      onItemTap: (id) => _navigateToItem(id, 'annotation'),
                      onItemSelected: _onItemSelected,
                    ),

                    // Collections
                    CollectionsViewWidget(
                      collections: _collections,
                      isGridView: _isGridView,
                      isSelectionMode: _isSelectionMode,
                      selectedItems: _selectedItems,
                      searchQuery: _searchQuery,
                      sortBy: _sortBy,
                      onItemTap: (id) => _navigateToItem(id, 'collection'),
                      onItemSelected: _onItemSelected,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: ScaleTransition(
        scale: _fabScaleAnimation,
        child: WorkspaceFabWidget(
          selectedTabIndex: _selectedTabIndex,
          onPressed: _createNewItem,
        ),
      ),
    );
  }
}
