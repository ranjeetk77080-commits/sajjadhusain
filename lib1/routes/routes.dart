import 'package:flutter/material.dart';
import '../presentation/article_detail_screen/article/article_detail_screen.dart';
import '../presentation/onboarding_screen/onboarding_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/home_feed_screen/home_feed_screen.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/registration_screen/registration_screen.dart';
 import '../presentation/search_screen/search_screen.dart';
import '../presentation/workspace_screen/workspace_screen.dart';
import '../presentation/profile_screen/profile_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String onboarding = '/onboarding-screen';
  static const String splash = '/splash-screen';
  static const String homeFeed = '/home-feed-screen';
  static const String login = '/login-screen';
  static const String registration = '/registration-screen';
  static const String articleDetail = '/article-detail-screen';
  static const String searchScreen = '/search-screen';
  static const String workspaceScreen = '/workspace-screen';
  static const String profileScreen = '/profile-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    onboarding: (context) => const OnboardingScreen(),
    splash: (context) => const SplashScreen(),
    homeFeed: (context) => const HomeFeedScreen(),
    login: (context) => const LoginScreen(),
    registration: (context) => const RegistrationScreen(),
    articleDetail: (context) => const ArticleDetailScreen(),
    searchScreen: (context) => const SearchScreen(),
    workspaceScreen: (context) => const WorkspaceScreen(),
    profileScreen: (context) => const ProfileScreen(),
    // TODO: Add your other routes here
  };
}
