import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/calendar_view_toggle_widget.dart';
import './widgets/case_entry_card_widget.dart';
import './widgets/court_selector_widget.dart';
import './widgets/filter_bottom_sheet_widget.dart';

/// Cause List screen for court schedule management
class CauseList extends StatefulWidget {
  const CauseList({super.key});

  @override
  State<CauseList> createState() => _CauseListState();
}

class _CauseListState extends State<CauseList> {
  // State variables
  String _selectedCourt = 'Supreme Court of India';
  String _selectedView = 'daily';
  String _selectedFilter = 'all';
  DateTime _selectedDate = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String _searchQuery = '';

  // Mock courts
  final List<String> _courts = [
    'Supreme Court of India',
    'Delhi High Court',
    'Mumbai High Court',
    'Kolkata High Court',
    'Chennai High Court',
    'District Court - Delhi',
    'District Court - Mumbai',
  ];

  // Mock schedule entries
  final List<Map<String, dynamic>> _allCaseEntries = [
    {
      'id': 1,
      'caseName': 'State of Maharashtra vs. Rajesh Kumar',
      'time': '10:00 AM - 11:30 AM',
      'courtroom': 'Courtroom 3A',
      'hearingType': 'Criminal Appeal',
      'status': 'Scheduled',
      'date': DateTime.now(),
      'caseType': 'criminal',
      'isMyCases': true,
    },
    {
      'id': 2,
      'caseName': 'ABC Corporation vs. XYZ Limited',
      'time': '11:45 AM - 01:15 PM',
      'courtroom': 'Courtroom 5B',
      'hearingType': 'Civil Suit',
      'status': 'In Progress',
      'date': DateTime.now(),
      'caseType': 'civil',
      'isMyCases': true,
    },
    {
      'id': 3,
      'caseName': 'Priya Sharma vs. Amit Sharma',
      'time': '02:00 PM - 03:30 PM',
      'courtroom': 'Courtroom 2C',
      'hearingType': 'Divorce Petition',
      'status': 'Postponed',
      'date': DateTime.now(),
      'caseType': 'family',
      'isMyCases': false,
    },
    {
      'id': 4,
      'caseName': 'Tech Solutions Pvt Ltd vs. Revenue Department',
      'time': '03:45 PM - 05:00 PM',
      'courtroom': 'Courtroom 1A',
      'hearingType': 'Tax Appeal',
      'status': 'Scheduled',
      'date': DateTime.now(),
      'caseType': 'corporate',
      'isMyCases': true,
    },
    {
      'id': 5,
      'caseName': 'Union of India vs. Contractors Association',
      'time': '09:30 AM - 10:45 AM',
      'courtroom': 'Courtroom 4D',
      'hearingType': 'Writ Petition',
      'status': 'Completed',
      'date': DateTime.now().subtract(const Duration(days: 1)),
      'caseType': 'civil',
      'isMyCases': false,
    },
    {
      'id': 6,
      'caseName': 'Ramesh Patel vs. State Bank of India',
      'time': '11:00 AM - 12:30 PM',
      'courtroom': 'Courtroom 6E',
      'hearingType': 'Banking Dispute',
      'status': 'Scheduled',
      'date': DateTime.now().add(const Duration(days: 1)),
      'caseType': 'civil',
      'isMyCases': true,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Filtered list
  List<Map<String, dynamic>> get _filteredCaseEntries {
    return _allCaseEntries.where((entry) {
      final entryDate = entry['date'] as DateTime;

      if (!isSameDay(entryDate, _selectedDate)) return false;

      if (_searchQuery.isNotEmpty) {
        final name = (entry['caseName'] as String).toLowerCase();
        final type = (entry['hearingType'] as String).toLowerCase();
        final q = _searchQuery.toLowerCase();

        if (!name.contains(q) && !type.contains(q)) return false;
      }

      if (_selectedFilter != 'all') {
        if (_selectedFilter == 'my_cases') {
          return entry['isMyCases'] == true;
        }
        return entry['caseType'] == _selectedFilter;
      }

      return true;
    }).toList();
  }

  void _showCaseDetails(Map<String, dynamic> entry) {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => CaseDetailsBottomSheetWidget(
        caseEntry: entry,
        onAddToCalendar: () {
          Navigator.pop(context);
          _showToast('Added to calendar');
        },
        onSetReminder: () {
          Navigator.pop(context);
          _showToast('Reminder set');
        },
        onViewCaseFile: () {
          Navigator.pop(context);
          _showToast('Opening case file...');
        },
        onContactClient: () {
          Navigator.pop(context);
          _showToast('Opening contact...');
        },
      ),
    );
  }

  void _showFilterSheet() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        selectedFilter: _selectedFilter,
        onFilterChanged: (filter) {
          setState(() => _selectedFilter = filter);
          _showToast('Filter applied');
        },
        currentFilters: {},
        onApplyFilters: (filters) {},
      ),
    );
  }

  void _showToast(String message) {
    Fluttertoast.showToast(
      msg: message,
      gravity: ToastGravity.BOTTOM,
      toastLength: Toast.LENGTH_SHORT,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
      fontSize: 14,
    );
  }

  Future<void> _handleRefresh() async {
    HapticFeedback.mediumImpact();
    await Future.delayed(const Duration(seconds: 1));
    setState(() {});
    _showToast('Schedule updated');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      appBar:
          // ? CustomAppBar(
          //     variant: CustomAppBarVariant.search,
          //     searchController: _searchController,
          //     searchHint: 'Search cases, lawyers...',
          //     onSearchChanged: (q) => setState(() => _searchQuery = q),
          //     onSearchSubmitted: (q) => setState(() => _searchQuery = q),
          //     leading: IconButton(
          //       icon: CustomIconWidget(iconName: 'arrow_back', size: 24),
          //       onPressed: () {
          //         setState(() {
          //           _isSearching = false;
          //           _searchController.clear();
          //           _searchQuery = '';
          //         });
          //       },
          //     ),
          //   )
          CustomAppBar(
            title: 'Cause List',
            actions: [
              IconButton(
                icon: CustomIconWidget(iconName: 'search', size: 24),
                onPressed: () => setState(() => _isSearching = true),
              ),
              IconButton(
                icon: CustomIconWidget(iconName: 'filter_list', size: 24),
                onPressed: _showFilterSheet,
              ),
            ],
          ),

      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: 2.h),

                  // COURT SELECTOR
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: CourtSelectorWidget(
                      selectedCourt: _selectedCourt,
                      courts: _courts,
                      onCourtChanged: (c) {
                        if (c != null) {
                          setState(() => _selectedCourt = c);
                          _showToast('Switched to $c');
                        }
                      },
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // VIEW TOGGLE
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: CalendarViewToggleWidget(
                      selectedView: _selectedView,
                      onViewChanged: (v) {
                        setState(() => _selectedView = v);
                      },
                    ),
                  ),

                  SizedBox(height: 2.h),

                  _selectedView == 'daily'
                      ? _buildDailyView()
                      : _selectedView == 'weekly'
                      ? _buildWeeklyView()
                      : _buildMonthlyView(),
                ],
              ),
            ),

            // DAILY LIST
            _selectedView == 'daily'
                ? SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      // header
                      if (index == 0) {
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 4.w,
                            vertical: 2.h,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Today\'s Schedule',
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '${_filteredCaseEntries.length} cases',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: colors.onSurface.withOpacity(0.6),
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      final caseIndex = index - 1;
                      if (caseIndex >= _filteredCaseEntries.length) {
                        return SizedBox(height: 10.h);
                      }

                      final entry = _filteredCaseEntries[caseIndex];

                      return CaseEntryCardWidget(
                        caseEntry: entry,
                        onTap: () => _showCaseDetails(entry),
                        onMarkAttended: () => _showToast('Marked attended'),
                        onAddNotes: () => _showToast('Adding notes...'),
                        onShare: () => _showToast('Sharing...'),
                      );
                    }, childCount: _filteredCaseEntries.length + 2),
                  )
                : SliverToBoxAdapter(child: SizedBox(height: 10.h)),
          ],
        ),
      ),

      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/cause-list',
        onNavigate: (r) {
          if (r != '/cause-list') Navigator.pushNamed(context, r);
        },
      ),
    );
  }

  // DAILY VIEW
  Widget _buildDailyView() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.outline),
      ),
      child: Row(
        children: [
          // Previous
          IconButton(
            icon: CustomIconWidget(iconName: 'chevron_left', size: 24),
            onPressed: () {
              setState(() {
                _selectedDate = _selectedDate.subtract(const Duration(days: 1));
                _focusedDay = _selectedDate;
              });
            },
          ),

          Expanded(
            child: InkWell(
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (picked != null) {
                  setState(() {
                    _selectedDate = picked;
                    _focusedDay = picked;
                  });
                }
              },
              child: Column(
                children: [
                  Text(
                    _formatDate(_selectedDate),
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  Text(
                    _formatDay(_selectedDate),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurface.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Next
          IconButton(
            icon: CustomIconWidget(iconName: 'chevron_right', size: 24),
            onPressed: () {
              setState(() {
                _selectedDate = _selectedDate.add(const Duration(days: 1));
                _focusedDay = _selectedDate;
              });
            },
          ),
        ],
      ),
    );
  }

  // WEEKLY VIEW
  Widget _buildWeeklyView() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TableCalendar(
        firstDay: DateTime(2020),
        lastDay: DateTime(2030),
        focusedDay: _focusedDay,
        selectedDayPredicate: (d) => isSameDay(_selectedDate, d),
        calendarFormat: CalendarFormat.week,
        onDaySelected: (s, f) {
          setState(() {
            _selectedDate = s;
            _focusedDay = f;
          });
        },
        calendarStyle: CalendarStyle(
          selectedDecoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
          todayDecoration: BoxDecoration(
            color: colors.primary.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }

  // MONTHLY VIEW
  Widget _buildMonthlyView() {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outline),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TableCalendar(
        firstDay: DateTime(2020),
        lastDay: DateTime(2030),
        focusedDay: _focusedDay,
        selectedDayPredicate: (d) => isSameDay(_selectedDate, d),
        calendarFormat: CalendarFormat.month,
        onDaySelected: (s, f) {
          setState(() {
            _selectedDate = s;
            _focusedDay = f;
          });
        },
      ),
    );
  }

  // Formatters
  String _formatDate(DateTime d) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  String _formatDay(DateTime d) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[d.weekday - 1];
  }

  CustomAppBar({required String title, required List<IconButton> actions}) {}
}

// ------------------------------------------------------------
//      FULL WORKING CASE DETAILS BOTTOM SHEET WIDGET
// ------------------------------------------------------------

class CaseDetailsBottomSheetWidget extends StatelessWidget {
  final Map<String, dynamic> caseEntry;
  final VoidCallback onAddToCalendar;
  final VoidCallback onSetReminder;
  final VoidCallback onViewCaseFile;
  final VoidCallback onContactClient;

  const CaseDetailsBottomSheetWidget({
    super.key,
    required this.caseEntry,
    required this.onAddToCalendar,
    required this.onSetReminder,
    required this.onViewCaseFile,
    required this.onContactClient,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: EdgeInsets.all(5.w),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 45,
            height: 4,
            margin: EdgeInsets.only(bottom: 2.h),
            decoration: BoxDecoration(
              color: colors.outline,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          Text(
            caseEntry['caseName'],
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),

          SizedBox(height: 2.h),

          _actionTile(
            context,
            icon: Icons.calendar_today,
            label: "Add to Calendar",
            onTap: onAddToCalendar,
          ),
          _actionTile(
            context,
            icon: Icons.notifications_active,
            label: "Set Reminder",
            onTap: onSetReminder,
          ),
          _actionTile(
            context,
            icon: Icons.folder_open,
            label: "View Case File",
            onTap: onViewCaseFile,
          ),
          _actionTile(
            context,
            icon: Icons.call,
            label: "Contact Client",
            onTap: onContactClient,
          ),

          SizedBox(height: 2.h),
        ],
      ),
    );
  }

  Widget _actionTile(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    final colors = Theme.of(context).colorScheme;

    return ListTile(
      leading: Icon(icon, color: colors.primary),
      title: Text(label),
      onTap: onTap,
    );
  }
}
