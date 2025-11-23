import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  bool _showRetryOption = false;
  bool _isInitializing = true;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
    _initializeApp();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.0, 0.6, curve: Curves.easeInOut),
    ));

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.2, 0.8, curve: Curves.elasticOut),
    ));

    _animationController.forward();
  }

  Future<void> _initializeApp() async {
    try {
      setState(() {
        _isInitializing = true;
        _showRetryOption = false;
      });

      // Simulate critical background tasks
      await Future.wait([
        _checkJWTTokenValidity(),
        _loadUserPreferences(),
        _fetchLegalNewsCache(),
        _prepareOfflineContent(),
      ]);

      // Minimum splash display time
      await Future.delayed(const Duration(milliseconds: 2500));

      if (mounted) {
        _navigateToNextScreen();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isInitializing = false;
          _showRetryOption = true;
        });

        // Auto-retry after 5 seconds
        Future.delayed(const Duration(seconds: 5), () {
          if (mounted && _showRetryOption) {
            _initializeApp();
          }
        });
      }
    }
  }

  Future<void> _checkJWTTokenValidity() async {
    // Simulate JWT token validation
    await Future.delayed(const Duration(milliseconds: 800));
  }

  Future<void> _loadUserPreferences() async {
    // Simulate loading user preferences
    await Future.delayed(const Duration(milliseconds: 600));
  }

  Future<void> _fetchLegalNewsCache() async {
    // Simulate fetching legal news cache
    await Future.delayed(const Duration(milliseconds: 700));
  }

  Future<void> _prepareOfflineContent() async {
    // Simulate preparing offline content
    await Future.delayed(const Duration(milliseconds: 500));
  }

  void _navigateToNextScreen() {
    // Mock authentication status check
    final bool isAuthenticated = _mockAuthenticationCheck();
    final bool isFirstTime = _mockFirstTimeCheck();

    if (isFirstTime) {
      Navigator.pushReplacementNamed(context, '/onboarding-screen');
    } else if (isAuthenticated) {
      Navigator.pushReplacementNamed(context, '/home-feed-screen');
    } else {
      Navigator.pushReplacementNamed(context, '/login-screen');
    }
  }

  bool _mockAuthenticationCheck() {
    // Mock logic: return false to simulate expired session
    return false;
  }

  bool _mockFirstTimeCheck() {
    // Mock logic: return true to simulate first-time user
    return true;
  }

  void _retryInitialization() {
    _initializeApp();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: AppTheme.primary,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppTheme.primary,
                AppTheme.primary.withValues(alpha: 0.8),
                AppTheme.primaryDark,
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Opacity(
                              opacity: _fadeAnimation.value,
                              child: _buildLogo(),
                            ),
                          );
                        },
                      ),
                      SizedBox(height: 4.h),
                      AnimatedBuilder(
                        animation: _fadeAnimation,
                        builder: (context, child) {
                          return Opacity(
                            opacity: _fadeAnimation.value,
                            child: _buildAppTitle(),
                          );
                        },
                      ),
                      SizedBox(height: 2.h),
                      AnimatedBuilder(
                        animation: _fadeAnimation,
                        builder: (context, child) {
                          return Opacity(
                            opacity: _fadeAnimation.value,
                            child: _buildTagline(),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                _buildBottomSection(),
                SizedBox(height: 4.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Container(
      width: 25.w,
      height: 25.w,
      decoration: BoxDecoration(
        color: AppTheme.background.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.background.withValues(alpha: 0.2),
          width: 2,
        ),
      ),
      child: Center(
        child: CustomIconWidget(
          iconName: 'account_balance',
          color: AppTheme.background,
          size: 12.w,
        ),
      ),
    );
  }

  Widget _buildAppTitle() {
    return Text(
      'LegalTech Pro',
      style: GoogleFonts.inter(
        fontSize: 24.sp,
        fontWeight: FontWeight.w700,
        color: AppTheme.background,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildTagline() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Text(
        'AI-Powered Legal Research & News',
        textAlign: TextAlign.center,
        style: GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: AppTheme.background.withValues(alpha: 0.8),
          letterSpacing: 0.3,
        ),
      ),
    );
  }

  Widget _buildBottomSection() {
    return Column(
      children: [
        _showRetryOption ? _buildRetrySection() : _buildLoadingSection(),
        SizedBox(height: 2.h),
        _buildVersionInfo(),
      ],
    );
  }

  Widget _buildLoadingSection() {
    return Column(
      children: [
        SizedBox(
          width: 8.w,
          height: 8.w,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              AppTheme.background.withValues(alpha: 0.8),
            ),
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          _isInitializing ? 'Initializing Legal Services...' : 'Loading...',
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            color: AppTheme.background.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }

  Widget _buildRetrySection() {
    return Column(
      children: [
        CustomIconWidget(
          iconName: 'error_outline',
          color: AppTheme.background.withValues(alpha: 0.8),
          size: 6.w,
        ),
        SizedBox(height: 1.h),
        Text(
          'Connection timeout',
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w500,
            color: AppTheme.background.withValues(alpha: 0.8),
          ),
        ),
        SizedBox(height: 1.h),
        TextButton(
          onPressed: _retryInitialization,
          style: TextButton.styleFrom(
            foregroundColor: AppTheme.background,
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(
                color: AppTheme.background.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
          ),
          child: Text(
            'Retry',
            style: GoogleFonts.inter(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVersionInfo() {
    return Text(
      'Version 1.0.0',
      style: GoogleFonts.inter(
        fontSize: 10.sp,
        fontWeight: FontWeight.w400,
        color: AppTheme.background.withValues(alpha: 0.5),
      ),
    );
  }
}
