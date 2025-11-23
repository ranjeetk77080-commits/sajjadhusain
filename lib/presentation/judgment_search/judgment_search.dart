import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sajjadhusain/presentation/ai_legal_assistant/ai_legal_assistant.dart';
import 'package:sizer/sizer.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/advanced_filter_section.dart';
import './widgets/saved_search_item.dart';
import './widgets/search_filter_chip.dart';
import './widgets/search_result_card.dart';

/// Judgment Search screen for advanced legal case law research
class JudgmentSearch extends StatefulWidget {
  const JudgmentSearch({super.key});

  @override
  State<JudgmentSearch> createState() => _JudgmentSearchState();
}

class _JudgmentSearchState extends State<JudgmentSearch>
    with TickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _isListening = false;
  bool _speechAvailable = false;

  List<String> _recentSearches = [
    'Contract breach cases 2024',
    'Property dispute Supreme Court',
    'Labor law violations',
  ];

  List<String> _searchSuggestions = [];
  bool _showSuggestions = false;

  Map<String, dynamic> _filters = {
    'courtLevels': <String>[],
    'startDate': null,
    'endDate': null,
    'judgeName': '',
    'caseTypes': <String>[],
    'legalTopics': <String>[],
  };

  List<String> _quickFilters = [
    'Recent',
    'Landmark',
    'High Court',
    'Supreme Court'
  ];
  String _selectedQuickFilter = '';

  bool _isSearching = false;
  List<Map<String, dynamic>> _searchResults = [];

  List<Map<String, dynamic>> _savedSearches = [
    {
      'id': 1,
      'name': 'Property Disputes 2024',
      'query': 'property dispute',
      'date': '2 days ago',
      'filters': {},
    },
    {
      'id': 2,
      'name': 'Contract Law Cases',
      'query': 'contract breach',
      'date': '1 week ago',
      'filters': {},
    },
  ];

  @override
  void initState() {
    super.initState();
    _initializeSpeech();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _initializeSpeech() async {
    _speechAvailable = await _speech.initialize(
      onStatus: (status) {
        if (status == 'done' || status == 'notListening') {
          setState(() => _isListening = false);
        }
      },
      onError: (error) {
        setState(() => _isListening = false);
      },
    );
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    if (query.isEmpty) {
      setState(() {
        _showSuggestions = false;
        _searchSuggestions = [];
      });
      return;
    }

    setState(() {
      _showSuggestions = true;
      _searchSuggestions = _generateSuggestions(query);
    });
  }

  List<String> _generateSuggestions(String query) {
    final allSuggestions = [
      'Contract breach cases',
      'Property dispute resolution',
      'Labor law violations',
      'Constitutional rights',
      'Tax evasion cases',
      'Corporate fraud',
      'Family law matters',
      'Environmental law',
      'Intellectual property rights',
      'Consumer protection',
    ];

    return allSuggestions
        .where((s) => s.toLowerCase().contains(query.toLowerCase()))
        .take(5)
        .toList();
  }

  Future<void> _startVoiceSearch() async {
    if (!_speechAvailable) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Speech recognition not available')),
      );
      return;
    }

    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }

    setState(() => _isListening = true);
    HapticFeedback.mediumImpact();

    await _speech.listen(
      onResult: (result) {
        setState(() {
          _searchController.text = result.recognizedWords;
          if (result.finalResult) {
            _isListening = false;
            _performSearch();
          }
        });
      },
      listenFor: const Duration(seconds: 30),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
    );
  }

  void _performSearch() {
    if (_searchController.text.isEmpty) return;

    setState(() {
      _isSearching = true;
      _showSuggestions = false;
    });

    if (!_recentSearches.contains(_searchController.text)) {
      _recentSearches.insert(0, _searchController.text);
      if (_recentSearches.length > 5) {
        _recentSearches.removeLast();
      }
    }

    Future.delayed(const Duration(milliseconds: 800), () {
      setState(() {
        _searchResults = _getMockSearchResults();
        _isSearching = false;
      });
    });
  }

  List<Map<String, dynamic>> _getMockSearchResults() {
    return [
      {
        'id': 1,
        'title': 'Mohd. Ahmed Khan vs Shah Bano Begum (1985)',
        'court': 'Supreme Court of India',
        'date': '04/23/1985',
        'keyPoints':
            'Landmark case establishing maintenance rights for divorced Muslim women under Section 125 CrPC. Court held that secular law applies to all citizens regardless of religion.',
        'relevanceScore': 95,
        'citation': 'AIR 1985 SC 945',
        'tags': ['Family Law', 'Constitutional Law', 'Landmark'],
      },
      {
        'id': 2,
        'title': 'Vishaka vs State of Rajasthan (1997)',
        'court': 'Supreme Court of India',
        'date': '08/13/1997',
        'keyPoints':
            'Established guidelines for prevention of sexual harassment at workplace. Led to the Sexual Harassment of Women at Workplace Act, 2013.',
        'relevanceScore': 88,
        'citation': 'AIR 1997 SC 3011',
        'tags': ['Labor Law', 'Women Rights', 'Landmark'],
      },
      {
        'id': 3,
        'title': 'Kesavananda Bharati vs State of Kerala (1973)',
        'court': 'Supreme Court of India',
        'date': '04/24/1973',
        'keyPoints':
            'Established the basic structure doctrine - Parliament cannot alter the basic structure of the Constitution. Most cited constitutional case in India.',
        'relevanceScore': 92,
        'citation': 'AIR 1973 SC 1461',
        'tags': ['Constitutional Law', 'Landmark', 'Basic Structure'],
      },
      {
        'id': 4,
        'title': 'M.C. Mehta vs Union of India (1987)',
        'court': 'Supreme Court of India',
        'date': '12/20/1987',
        'keyPoints':
            'Oleum gas leak case establishing absolute liability principle for hazardous industries. Expanded scope of Article 21 to include right to clean environment.',
        'relevanceScore': 85,
        'citation': 'AIR 1987 SC 1086',
        'tags': ['Environmental Law', 'Public Interest', 'Landmark'],
      },
      {
        'id': 5,
        'title': 'Maneka Gandhi vs Union of India (1978)',
        'court': 'Supreme Court of India',
        'date': '01/25/1978',
        'keyPoints':
            'Expanded interpretation of Article 21 - right to life includes right to live with dignity. Procedure must be fair, just and reasonable.',
        'relevanceScore': 90,
        'citation': 'AIR 1978 SC 597',
        'tags': ['Constitutional Law', 'Fundamental Rights', 'Landmark'],
      },
    ];
  }

  Future<void> _showAdvancedFilters() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SizedBox(
        height: 80.h,
        child: AdvancedFilterSection(
          filters: _filters,
          onFiltersChanged: (filters) => _filters = filters,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        _filters = result;
      });
      _performSearch();
    }
  }

  void _showSavedSearches() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => SizedBox(
        height: 70.h,
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(4.w),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName: 'bookmark',
                    size: 24,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  SizedBox(width: 2.w),
                  Text(
                    'Saved Searches',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),
            Expanded(
              child: _savedSearches.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomIconWidget(
                            iconName: 'bookmark_border',
                            size: 64,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurface
                                .withValues(alpha: 0.3),
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            'No saved searches yet',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.6),
                                ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _savedSearches.length,
                      itemBuilder: (context, index) {
                        return SavedSearchItem(
                          savedSearch: _savedSearches[index],
                          onTap: () {
                            Navigator.pop(context);
                            _searchController.text =
                                _savedSearches[index]['query'] as String;
                            _performSearch();
                          },
                          onDelete: () {
                            setState(() {
                              _savedSearches.removeAt(index);
                            });
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Saved search deleted')),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveCurrentSearch() {
    if (_searchController.text.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) {
        final nameController = TextEditingController();
        return AlertDialog(
          title: const Text('Save Search'),
          content: TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Search Name',
              hintText: 'Enter a name for this search',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  setState(() {
                    _savedSearches.insert(0, {
                      'id': DateTime.now().millisecondsSinceEpoch,
                      'name': nameController.text,
                      'query': _searchController.text,
                      'date': 'Just now',
                      'filters': Map.from(_filters),
                    });
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Search saved successfully')),
                  );
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  int _getActiveFilterCount() {
    int count = 0;
    if ((_filters['courtLevels'] as List<String>).isNotEmpty) count++;
    if (_filters['startDate'] != null) count++;
    if (_filters['endDate'] != null) count++;
    if ((_filters['judgeName'] as String).isNotEmpty) count++;
    if ((_filters['caseTypes'] as List<String>).isNotEmpty) count++;
    if ((_filters['legalTopics'] as List<String>).isNotEmpty) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Judgment Search',
        variant: CustomAppBarVariant.standard,
        actions: [
          IconButton(
            icon: Badge(
              isLabelVisible: _savedSearches.isNotEmpty,
              label: Text(_savedSearches.length.toString()),
              child: CustomIconWidget(
                iconName: 'bookmark',
                size: 24,
                color: colorScheme.onSurface,
              ),
            ),
            onPressed: _showSavedSearches,
            tooltip: 'Saved Searches',
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'save',
              size: 24,
              color: colorScheme.onSurface,
            ),
            onPressed: _saveCurrentSearch,
            tooltip: 'Save Search',
          ),
        ],
      ),
      body: Column(
        children: [
          _buildSearchHeader(),
          _buildQuickFilters(),
          Expanded(
            child: _buildSearchContent(),
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/judgment-search',
        onNavigate: (route) {
          if (route != '/judgment-search') {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }

  Widget _buildSearchHeader() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search legal cases...',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(3.w),
                      child: CustomIconWidget(
                        iconName: 'search',
                        size: 24,
                        color: colorScheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                    suffixIcon: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_searchController.text.isNotEmpty)
                          IconButton(
                            icon: CustomIconWidget(
                              iconName: 'clear',
                              size: 20,
                              color:
                                  colorScheme.onSurface.withValues(alpha: 0.6),
                            ),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchResults = [];
                                _showSuggestions = false;
                              });
                            },
                          ),
                        IconButton(
                          icon: CustomIconWidget(
                            iconName: _isListening ? 'mic' : 'mic_none',
                            size: 24,
                            color: _isListening
                                ? colorScheme.error
                                : colorScheme.primary,
                          ),
                          onPressed: _startVoiceSearch,
                        ),
                      ],
                    ),
                  ),
                  onSubmitted: (_) => _performSearch(),
                ),
              ),
              SizedBox(width: 2.w),
              IconButton(
                icon: Badge(
                  isLabelVisible: _getActiveFilterCount() > 0,
                  label: Text(_getActiveFilterCount().toString()),
                  child: CustomIconWidget(
                    iconName: 'tune',
                    size: 24,
                    color: colorScheme.primary,
                  ),
                ),
                onPressed: _showAdvancedFilters,
                tooltip: 'Advanced Filters',
              ),
            ],
          ),
          if (_showSuggestions && _searchSuggestions.isNotEmpty)
            Container(
              margin: EdgeInsets.only(top: 2.h),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(8),
              ),
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _searchSuggestions.length,
                separatorBuilder: (context, index) => Divider(
                  height: 1,
                  color: colorScheme.outline.withValues(alpha: 0.2),
                ),
                itemBuilder: (context, index) {
                  return ListTile(
                    dense: true,
                    leading: CustomIconWidget(
                      iconName: 'search',
                      size: 20,
                      color: colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                    title: Text(_searchSuggestions[index]),
                    onTap: () {
                      _searchController.text = _searchSuggestions[index];
                      _performSearch();
                    },
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildQuickFilters() {
    return Container(
      height: 6.h,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _quickFilters.length,
        separatorBuilder: (context, index) => SizedBox(width: 2.w),
        itemBuilder: (context, index) {
          final filter = _quickFilters[index];
          return SearchFilterChip(
            label: filter,
            isSelected: _selectedQuickFilter == filter,
            onTap: () {
              setState(() {
                _selectedQuickFilter =
                    _selectedQuickFilter == filter ? '' : filter;
              });
              _performSearch();
            },
          );
        },
      ),
    );
  }

  Widget _buildSearchContent() {
    if (_isSearching) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary,
            ),
            SizedBox(height: 2.h),
            Text(
              'Searching legal database...',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      );
    }

    if (_searchResults.isEmpty && _searchController.text.isEmpty) {
      return _buildEmptyState();
    }

    if (_searchResults.isEmpty) {
      return _buildNoResultsState();
    }

    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
          child: Row(
            children: [
              Text(
                '${_searchResults.length} results found',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: Theme.of(context)
                          .colorScheme
                          .onSurface
                          .withValues(alpha: 0.7),
                    ),
              ),
              const Spacer(),
              TextButton.icon(
                onPressed: () {
                  // Sort functionality
                },
                icon: CustomIconWidget(
                  iconName: 'sort',
                  size: 16,
                  color: Theme.of(context).colorScheme.primary,
                ),
                label: const Text('Sort'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: _searchResults.length,
            itemBuilder: (context, index) {
              return SearchResultCard(
                caseData: _searchResults[index],
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content:
                          Text('Opening ${_searchResults[index]['title']}'),
                    ),
                  );
                },
                onDownload: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Downloading judgment PDF...')),
                  );
                },
                onBookmark: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Judgment bookmarked')),
                  );
                },
                onShare: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Sharing judgment...')),
                  );
                },
                onAddToCase: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Added to case file')),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        children: [
          SizedBox(height: 4.h),
          CustomIconWidget(
            iconName: 'search',
            size: 80,
            color: colorScheme.onSurface.withValues(alpha: 0.2),
          ),
          SizedBox(height: 2.h),
          Text(
            'Search Legal Cases',
            style: theme.textTheme.headlineSmall,
          ),
          SizedBox(height: 1.h),
          Text(
            'Enter keywords, case names, or legal topics to find relevant judgments',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurface.withValues(alpha: 0.6),
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          if (_recentSearches.isNotEmpty) ...[
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Recent Searches',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(height: 1.h),
            ...(_recentSearches.map((search) {
              return ListTile(
                leading: CustomIconWidget(
                  iconName: 'history',
                  size: 20,
                  color: colorScheme.onSurface.withValues(alpha: 0.6),
                ),
                title: Text(search),
                trailing: IconButton(
                  icon: CustomIconWidget(
                    iconName: 'close',
                    size: 18,
                    color: colorScheme.onSurface.withValues(alpha: 0.4),
                  ),
                  onPressed: () {
                    setState(() {
                      _recentSearches.remove(search);
                    });
                  },
                ),
                onTap: () {
                  _searchController.text = search;
                  _performSearch();
                },
              );
            }).toList()),
            SizedBox(height: 2.h),
          ],
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Popular Categories',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 1.h),
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: [
              'Constitutional Law',
              'Contract Law',
              'Property Rights',
              'Criminal Law',
              'Labor Law',
              'Tax Law',
            ].map((category) {
              return ActionChip(
                label: Text(category),
                onPressed: () {
                  _searchController.text = category;
                  _performSearch();
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNoResultsState() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              size: 80,
              color: colorScheme.onSurface.withValues(alpha: 0.2),
            ),
            SizedBox(height: 2.h),
            Text(
              'No Results Found',
              style: theme.textTheme.headlineSmall,
            ),
            SizedBox(height: 1.h),
            Text(
              'Try adjusting your search terms or filters',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface.withValues(alpha: 0.6),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 3.h),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _filters = {
                    'courtLevels': <String>[],
                    'startDate': null,
                    'endDate': null,
                    'judgeName': '',
                    'caseTypes': <String>[],
                    'legalTopics': <String>[],
                  };
                  _selectedQuickFilter = '';
                });
                _performSearch();
              },
              icon: CustomIconWidget(
                iconName: 'refresh',
                size: 20,
                color: colorScheme.onPrimary,
              ),
              label: const Text('Clear Filters'),
            ),
          ],
        ),
      ),
    );
  }
  
  SearchFilterChip({required String label, required bool isSelected, required Null Function() onTap}) {}
  
  PreferredSizeWidget? CustomAppBar({required String title, required variant, required List<IconButton> actions}) {}
  
  Widget? AdvancedFilterSection({required Map<String, dynamic> filters, required Function(dynamic filters) onFiltersChanged}) {}
}
