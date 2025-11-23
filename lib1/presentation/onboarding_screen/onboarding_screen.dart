import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import 'widgets/language_selector_widget.dart';
import 'widgets/onboarding_card_widget.dart';
import 'widgets/page_indicator_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  int _currentIndex = 0;
  String _selectedLanguage = 'en';

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "AI-Powered Judgment Summaries",
      "description":
          "Get instant tweet-sized, 150-word, and detailed summaries of complex legal judgments powered by advanced AI technology.",
      "imageUrl":
          "https://images.unsplash.com/photo-1589829545856-d10d557cf95f?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    },
    {
      "title": "Offline Reading & Research",
      "description":
          "Download judgments, save annotations, and continue your legal research even without internet connectivity.",
      "imageUrl":
          "https://images.pexels.com/photos/159711/books-bookstore-book-reading-159711.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
    },
    {
      "title": "Personalized Legal Workspace",
      "description":
          "Organize bookmarks, highlights, and annotations in your personal workspace with cloud synchronization across devices.",
      "imageUrl":
          "https://images.pixabay.com/photo/2016/11/29/06/15/plans-1867745_1280.jpg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=2",
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index;
    });

    // Haptic feedback for iOS-like experience
    HapticFeedback.selectionClick();
  }

  void _onLanguageChanged(String languageCode) {
    setState(() {
      _selectedLanguage = languageCode;
    });

    // Update onboarding content based on language
    if (languageCode == 'hi') {
      _updateHindiContent();
    } else {
      _updateEnglishContent();
    }
  }

  void _updateHindiContent() {
    _onboardingData[0]['title'] = 'AI-संचालित निर्णय सारांश';
    _onboardingData[0]['description'] =
        'उन्नत AI तकनीक द्वारा संचालित जटिल कानूनी निर्णयों के तत्काल ट्वीट-आकार, 150-शब्द और विस्तृत सारांश प्राप्त करें।';

    _onboardingData[1]['title'] = 'ऑफलाइन पठन और अनुसंधान';
    _onboardingData[1]['description'] =
        'निर्णय डाउनलोड करें, एनोटेशन सेव करें, और इंटरनेट कनेक्टिविटी के बिना भी अपना कानूनी अनुसंधान जारी रखें।';

    _onboardingData[2]['title'] = 'व्यक्तिगत कानूनी कार्यक्षेत्र';
    _onboardingData[2]['description'] =
        'डिवाइसेस में क्लाउड सिंक्रोनाइज़ेशन के साथ अपने व्यक्तिगत कार्यक्षेत्र में बुकमार्क, हाइलाइट्स और एनोटेशन व्यवस्थित करें।';
  }

  void _updateEnglishContent() {
    _onboardingData[0]['title'] = 'AI-Powered Judgment Summaries';
    _onboardingData[0]['description'] =
        'Get instant tweet-sized, 150-word, and detailed summaries of complex legal judgments powered by advanced AI technology.';

    _onboardingData[1]['title'] = 'Offline Reading & Research';
    _onboardingData[1]['description'] =
        'Download judgments, save annotations, and continue your legal research even without internet connectivity.';

    _onboardingData[2]['title'] = 'Personalized Legal Workspace';
    _onboardingData[2]['description'] =
        'Organize bookmarks, highlights, and annotations in your personal workspace with cloud synchronization across devices.';
  }

  void _onNextPressed() {
    if (_currentIndex < _onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _onGetStarted();
    }
  }

  void _onSkipPressed() {
    Navigator.pushReplacementNamed(context, '/login-screen');
  }

  void _onGetStarted() {
    // Store onboarding completion flag
    _storeOnboardingCompletion();
    Navigator.pushReplacementNamed(context, '/login-screen');
  }

  void _storeOnboardingCompletion() {
    // This would typically use SharedPreferences to store the flag
    // For now, we'll just navigate to the next screen
  }

  String get _buttonText {
    if (_selectedLanguage == 'hi') {
      return _currentIndex == _onboardingData.length - 1 ? 'शुरू करें' : 'अगला';
    }
    return _currentIndex == _onboardingData.length - 1 ? 'Get Started' : 'Next';
  }

  String get _skipText {
    return _selectedLanguage == 'hi' ? 'छोड़ें' : 'Skip';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            children: [
              // Top Section with Skip Button
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Logo/Brand Space
                    SizedBox(width: 15.w),

                    // Skip Button
                    TextButton(
                      onPressed: _onSkipPressed,
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.symmetric(
                            horizontal: 4.w, vertical: 1.h),
                      ),
                      child: Text(
                        _skipText,
                        style:
                            AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Main Content Area
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemCount: _onboardingData.length,
                  itemBuilder: (context, index) {
                    final data = _onboardingData[index];
                    return OnboardingCardWidget(
                      title: data['title'] as String,
                      description: data['description'] as String,
                      imageUrl: data['imageUrl'] as String,
                      isActive: index == _currentIndex,
                    );
                  },
                ),
              ),

              // Bottom Section
              Container(
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
                child: Column(
                  children: [
                    // Page Indicators
                    PageIndicatorWidget(
                      currentIndex: _currentIndex,
                      totalPages: _onboardingData.length,
                    ),

                    SizedBox(height: 3.h),

                    // Language Selector
                    LanguageSelectorWidget(
                      selectedLanguage: _selectedLanguage,
                      onLanguageChanged: _onLanguageChanged,
                    ),

                    SizedBox(height: 3.h),

                    // Primary CTA Button
                    SizedBox(
                      width: double.infinity,
                      height: 6.h,
                      child: ElevatedButton(
                        onPressed: _onNextPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              AppTheme.lightTheme.colorScheme.primary,
                          foregroundColor:
                              AppTheme.lightTheme.colorScheme.onPrimary,
                          elevation: 2,
                          shadowColor: AppTheme.lightTheme.colorScheme.shadow
                              .withValues(alpha: 0.2),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _buttonText,
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                color:
                                    AppTheme.lightTheme.colorScheme.onPrimary,
                                fontWeight: FontWeight.w600,
                                letterSpacing: 0.5,
                              ),
                            ),
                            if (_currentIndex < _onboardingData.length - 1) ...[
                              SizedBox(width: 2.w),
                              CustomIconWidget(
                                iconName: 'arrow_forward',
                                color:
                                    AppTheme.lightTheme.colorScheme.onPrimary,
                                size: 20,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: 1.h),

                    // Subscription Benefits Mention
                    if (_currentIndex == _onboardingData.length - 1)
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 2.w),
                        child: Text(
                          _selectedLanguage == 'hi'
                              ? 'प्रीमियम सुविधाओं के साथ अपने कानूनी अनुसंधान को बेहतर बनाएं'
                              : 'Enhance your legal research with premium features',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                            fontStyle: FontStyle.italic,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
