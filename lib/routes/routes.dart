import 'package:flutter/material.dart';
import '../presentation/ai_legal_assistant/ai_legal_assistant.dart';
import '../presentation/home_dashboard/home_dashboard.dart';
import '../presentation/cause_list/cause_list.dart';
import '../presentation/judgment_search/judgment_search.dart';
import '../presentation/legal_news_feed/legal_news_feed.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String aiLegalAssistant = '/ai-legal-assistant';
  static const String homeDashboard = '/home-dashboard';
  static const String causeList = '/cause-list';
  static const String judgmentSearch = '/judgment-search';
  static const String followedCases = '/followed-cases';
  static const String legalNewsFeed = '/legal-news-feed';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const HomeDashboard(),
    aiLegalAssistant: (context) => const AiLegalAssistant(),
    homeDashboard: (context) => const HomeDashboard(),
    causeList: (context) => const CauseList(),
    judgmentSearch: (context) => const JudgmentSearch(),
    legalNewsFeed: (context) => const LegalNewsFeed(),
    // TODO: Add your other routes here
  };
}
