import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import '../../widgets/custom_bottom_bar.dart';
import './widgets/date_separator_widget.dart';
import './widgets/message_bubble_widget.dart';
import './widgets/message_input_widget.dart';
import './widgets/quick_suggestion_chip_widget.dart';
import './widgets/typing_indicator_widget.dart';

/// AI Legal Assistant screen providing conversational legal guidance
class AiLegalAssistant extends StatefulWidget {
  const AiLegalAssistant({super.key});

  @override
  State<AiLegalAssistant> createState() => _AiLegalAssistantState();
}

class _AiLegalAssistantState extends State<AiLegalAssistant> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, dynamic>> _messages = [];
  bool _isTyping = false;
  bool _showSuggestions = true;

  final List<String> _quickSuggestions = [
    'Draft Contract Clause',
    'Legal Precedent Search',
    'Case Law Analysis',
    'Document Review',
  ];

  @override
  void initState() {
    super.initState();
    _initializeChat();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _initializeChat() {
    setState(() {
      _messages.add({
        'message':
            'Hello! I\'m your AI Legal Assistant. I can help you with legal research, document analysis, contract drafting, and case law queries. How can I assist you today?',
        'isUser': false,
        'timestamp': DateTime.now(),
      });
    });
  }

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;

    setState(() {
      _messages.add({
        'message': text,
        'isUser': true,
        'timestamp': DateTime.now(),
      });
      _showSuggestions = false;
    });

    _messageController.clear();
    _scrollToBottom();
    _simulateAIResponse(text);
  }

  void _simulateAIResponse(String userQuery) {
    setState(() => _isTyping = true);

    Future.delayed(Duration(seconds: 2), () {
      if (!mounted) return;

      String response = _generateAIResponse(userQuery);

      setState(() {
        _isTyping = false;
        _messages.add({
          'message': response,
          'isUser': false,
          'timestamp': DateTime.now(),
        });
      });

      _scrollToBottom();
    });
  }

  String _generateAIResponse(String query) {
    final lowerQuery = query.toLowerCase();

    if (lowerQuery.contains('contract') || lowerQuery.contains('clause')) {
      return 'For contract drafting, I recommend including these essential clauses:\n\n1. Parties and Definitions\n2. Scope of Work/Services\n3. Payment Terms\n4. Confidentiality\n5. Termination Conditions\n6. Dispute Resolution\n\nWould you like me to draft a specific clause for you?';
    } else if (lowerQuery.contains('precedent') ||
        lowerQuery.contains('case law')) {
      return 'I can help you search for relevant legal precedents. Key considerations:\n\n• Jurisdiction (Federal/State)\n• Practice Area\n• Date Range\n• Specific Legal Issues\n\nPlease provide more details about the case type you\'re researching.';
    } else if (lowerQuery.contains('analysis') ||
        lowerQuery.contains('review')) {
      return 'For legal document analysis, I can help with:\n\n✓ Contract Review\n✓ Risk Assessment\n✓ Compliance Check\n✓ Legal Opinion\n\nPlease upload the document you\'d like me to analyze using the attachment button.';
    } else {
      return 'I understand you\'re asking about "${query}". Based on legal principles and current jurisprudence, I can provide guidance on:\n\n• Relevant statutes and regulations\n• Case law precedents\n• Practical legal strategies\n• Documentation requirements\n\nCould you provide more specific details about your legal question?';
    }
  }

  void _scrollToBottom() {
    Future.delayed(Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSuggestionTap(String suggestion) {
    _messageController.text = suggestion;
    _sendMessage(suggestion);
  }

  void _handleVoiceInput(String text) {
    _messageController.text = text;
    _sendMessage(text);
  }

  void _handleFileAttached(PlatformFile file) {
    setState(() {
      _messages.add({
        'message': 'Document attached: ${file.name}\n\nAnalyzing document...',
        'isUser': true,
        'timestamp': DateTime.now(),
      });
    });

    _scrollToBottom();

    Future.delayed(Duration(seconds: 3), () {
      if (!mounted) return;

      setState(() {
        _messages.add({
          'message':
              'Document Analysis Complete:\n\n✓ Document Type: ${file.extension?.toUpperCase() ?? 'Unknown'}\n✓ Pages: Estimated 5-10 pages\n✓ Key Sections Identified: 8\n✓ Legal Issues Found: 2 potential concerns\n\nWould you like a detailed analysis of specific sections?',
          'isUser': false,
          'timestamp': DateTime.now(),
        });
      });

      _scrollToBottom();
    });
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Search Conversations'),
        content: TextField(
          decoration: InputDecoration(
            hintText: 'Search messages...',
            prefixIcon: Icon(Icons.search),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Search functionality coming soon')),
              );
            },
            child: Text('Search'),
          ),
        ],
      ),
    );
  }

  void _showExportDialog() {
    final theme = Theme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: theme.colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CustomIconWidget(
                iconName: 'picture_as_pdf',
                color: theme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text('Export as PDF', style: theme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Exporting conversation as PDF...')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'description',
                color: theme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text('Export as Text', style: theme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Exporting conversation as text...')),
                );
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'email',
                color: theme.colorScheme.onSurface,
                size: 24,
              ),
              title:
                  Text('Email Conversation', style: theme.textTheme.bodyLarge),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Opening email client...')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSettingsDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('AI Assistant Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SwitchListTile(
              title: Text('Voice Input'),
              value: true,
              onChanged: (value) {},
            ),
            SwitchListTile(
              title: Text('Auto-save Conversations'),
              value: true,
              onChanged: (value) {},
            ),
            SwitchListTile(
              title: Text('Legal Citations'),
              value: true,
              onChanged: (value) {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      appBar: CustomAppBar(
        title: 'AI Legal Assistant',
        variant: CustomAppBarVariant.standard,
        actions: [
          CustomAppBarVariant.searchAction(
            onPressed: _showSearchDialog,
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'file_download',
              color: colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _showExportDialog,
            tooltip: 'Export conversation',
          ),
          IconButton(
            icon: CustomIconWidget(
              iconName: 'settings',
              color: colorScheme.onSurface,
              size: 24,
            ),
            onPressed: _showSettingsDialog,
            tooltip: 'Settings',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.symmetric(vertical: 2.h),
              itemCount: _messages.length +
                  (_isTyping ? 1 : 0) +
                  _getDateSeparatorCount(),
              itemBuilder: (context, index) {
                int messageIndex = index;
                int separatorCount = 0;

                for (int i = 0;
                    i < _messages.length && messageIndex >= 0;
                    i++) {
                  if (i > 0 && _shouldShowDateSeparator(i)) {
                    if (messageIndex == separatorCount) {
                      return DateSeparatorWidget(
                        date: (_messages[i]['timestamp'] as DateTime),
                      );
                    }
                    separatorCount++;
                    messageIndex--;
                  }

                  if (messageIndex == separatorCount) {
                    final message = _messages[i];
                    return MessageBubbleWidget(
                      message: message['message'] as String,
                      isUser: message['isUser'] as bool,
                      timestamp: message['timestamp'] as DateTime,
                    );
                  }
                  messageIndex--;
                }

                if (_isTyping &&
                    index == _messages.length + _getDateSeparatorCount()) {
                  return TypingIndicatorWidget();
                }

                return SizedBox.shrink();
              },
            ),
          ),
          if (_showSuggestions && _messages.length <= 1)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: _quickSuggestions.map((suggestion) {
                    return Padding(
                      padding: EdgeInsets.only(right: 2.w),
                      child: QuickSuggestionChipWidget(
                        label: suggestion,
                        onTap: () => _handleSuggestionTap(suggestion),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          MessageInputWidget(
            controller: _messageController,
            onSend: () => _sendMessage(_messageController.text),
            onVoiceInput: _handleVoiceInput,
            onFileAttached: _handleFileAttached,
          ),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        currentRoute: '/ai-legal-assistant',
        onNavigate: (route) {
          if (route != '/ai-legal-assistant') {
            Navigator.pushNamed(context, route);
          }
        },
      ),
    );
  }

  bool _shouldShowDateSeparator(int index) {
    if (index == 0) return false;

    final currentDate = (_messages[index]['timestamp'] as DateTime);
    final previousDate = (_messages[index - 1]['timestamp'] as DateTime);

    return currentDate.day != previousDate.day ||
        currentDate.month != previousDate.month ||
        currentDate.year != previousDate.year;
  }

  int _getDateSeparatorCount() {
    int count = 0;
    for (int i = 1; i < _messages.length; i++) {
      if (_shouldShowDateSeparator(i)) {
        count++;
      }
    }
    return count;
  }
  
  PreferredSizeWidget? CustomAppBar({required String title, required variant, required List<dynamic> actions}) {}
}

class CustomAppBarVariant {
  static get standard => null;

  static get search => null;

  static get large => null;
  
  static searchAction({required void Function() onPressed}) {}
}
