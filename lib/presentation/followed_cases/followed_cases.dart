import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
 import 'widgets/otp_verification_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with TickerProviderStateMixin {
  bool _isLoading = false;
  bool _showOtpVerification = false;
  bool _showBiometricAuth = false;
  String _currentEmail = '';
  String? _errorMessage;

  // Mock credentials for testing
  final Map<String, String> _mockCredentials = {
    'lawyer@legaltech.com': 'lawyer123',
    'student@legaltech.com': 'student123',
    'admin@legaltech.com': 'admin123',
  };

  @override
  void initState() {
    super.initState();
    // Check if user has previously logged in successfully to show biometric option
    _checkBiometricAvailability();
  }

  void _checkBiometricAvailability() {
    // Simulate checking if user has previously logged in successfully
    // In real app, this would check SharedPreferences or secure storage
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _showBiometricAuth =
              true; // Show biometric option after successful first login
        });
      }
    });
  }

  Future<void> _handleLogin(String email, String password) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 2));

      // Check mock credentials
      if (_mockCredentials.containsKey(email.toLowerCase()) &&
          _mockCredentials[email.toLowerCase()] == password) {
        // Successful login - trigger haptic feedback
        HapticFeedback.lightImpact();

        // Store email for OTP verification
        _currentEmail = email;

        // Show OTP verification for enhanced security
        setState(() {
          _showOtpVerification = true;
          _isLoading = false;
        });
      } else {
        // Invalid credentials
        setState(() {
          _errorMessage =
              'Invalid email or password. Please check your credentials and try again.';
          _isLoading = false;
        });

        // Error haptic feedback
        HapticFeedback.mediumImpact();
      }
    } catch (e) {
      setState(() {
        _errorMessage =
            'Network error. Please check your connection and try again.';
        _isLoading = false;
      });
    }
  }

  Future<void> _handleOtpVerification(String otp) async {
    setState(() {
      _isLoading = true;
    });

    try {
      // Simulate OTP verification
      await Future.delayed(const Duration(seconds: 1));

      // Mock OTP verification (accept any 6-digit OTP)
      if (otp.length == 6) {
        // Success haptic feedback
        HapticFeedback.lightImpact();

        // Navigate to home feed
        Navigator.pushReplacementNamed(context, '/home-feed-screen');
      } else {
        setState(() {
          _errorMessage = 'Invalid OTP. Please try again.';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'OTP verification failed. Please try again.';
        _isLoading = false;
      });
    }
  }

  void _handleResendOtp() {
    // Simulate resending OTP
    setState(() {
      _errorMessage = null;
    });

    // Show success message (in real app, this would trigger actual OTP send)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'OTP sent to $_currentEmail',
          style: GoogleFonts.inter(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.all(4.w),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2.w),
        ),
      ),
    );
  }

  void _handleBiometricAuth() {
    // Simulate biometric authentication
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        // Success haptic feedback
        HapticFeedback.lightImpact();

        // Navigate directly to home feed
        Navigator.pushReplacementNamed(context, '/home-feed-screen');
      }
    });
  }

  void _handleBackToLogin() {
    setState(() {
      _showOtpVerification = false;
      _errorMessage = null;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.top -
                  MediaQuery.of(context).padding.bottom,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 6.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 8.h),

                  // App Logo and Title
                  Column(
                    children: [
                      Container(
                        width: 20.w,
                        height: 20.w,
                        decoration: BoxDecoration(
                          color: AppTheme.lightTheme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(4.w),
                          boxShadow: [
                            BoxShadow(
                              color: AppTheme.lightTheme.colorScheme.primary
                                  .withValues(alpha: 0.3),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Center(
                          child: CustomIconWidget(
                            iconName: 'gavel',
                            color: AppTheme.lightTheme.colorScheme.onPrimary,
                            size: 10.w,
                          ),
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Text(
                        'LegalTech Pro',
                        style: GoogleFonts.inter(
                          fontSize: 24.sp,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.lightTheme.colorScheme.onSurface,
                          letterSpacing: -0.5,
                        ),
                      ),
                      SizedBox(height: 1.h),
                      Text(
                        'Your Legal Research Companion',
                        style: GoogleFonts.inter(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 6.h),

                  // Error Message
                  if (_errorMessage != null) ...[
                    Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: AppTheme.lightTheme.colorScheme.error
                            .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(2.w),
                        border: Border.all(
                          color: AppTheme.lightTheme.colorScheme.error
                              .withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'error',
                            color: AppTheme.lightTheme.colorScheme.error,
                            size: 5.w,
                          ),
                          SizedBox(width: 3.w),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: GoogleFonts.inter(
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w400,
                                color: AppTheme.lightTheme.colorScheme.error,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 2.h),
                  ],

                  // Login Form or OTP Verification
                  if (!_showOtpVerification) ...[
                    LoginFormWidget(
                      onLogin: _handleLogin,
                      isLoading: _isLoading,
                    ),

                    // Biometric Authentication Option
                    BiometricAuthWidget(
                      onBiometricAuth: _handleBiometricAuth,
                      isVisible: _showBiometricAuth && !_isLoading,
                    ),
                  ] else ...[
                    // Back Button for OTP Screen
                    Row(
                      children: [
                        IconButton(
                          onPressed: _isLoading ? null : _handleBackToLogin,
                          icon: CustomIconWidget(
                            iconName: 'arrow_back',
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                            size: 6.w,
                          ),
                        ),
                        Text(
                          'Back to Login',
                          style: GoogleFonts.inter(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                            color: AppTheme.lightTheme.colorScheme.onSurface,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 2.h),

                    // OTP Verification Widget
                    OtpVerificationWidget(
                      onOtpSubmit: _handleOtpVerification,
                      onResendOtp: _handleResendOtp,
                      isLoading: _isLoading,
                      isVisible: _showOtpVerification,
                      email: _currentEmail,
                    ),
                  ],

                  SizedBox(height: 4.h),

                  // Sign Up Link
                  if (!_showOtpVerification) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'New to LegalTech Pro? ',
                          style: GoogleFonts.inter(
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400,
                            color: AppTheme
                                .lightTheme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        TextButton(
                          onPressed: _isLoading
                              ? null
                              : () {
                                  Navigator.pushNamed(
                                      context, '/registration-screen');
                                },
                          child: Text(
                            'Sign Up',
                            style: GoogleFonts.inter(
                              fontSize: 13.sp,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.lightTheme.colorScheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],

                  SizedBox(height: 4.h),

                  // Mock Credentials Info
                  if (!_showOtpVerification) ...[
                    Container(
                      padding: EdgeInsets.all(3.w),
                      decoration: BoxDecoration(
                        color: AppTheme.lightTheme.colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(2.w),
                        border: Border.all(
                          color: AppTheme.lightTheme.colorScheme.primary
                              .withValues(alpha: 0.3),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CustomIconWidget(
                                iconName: 'info',
                                color: AppTheme.lightTheme.colorScheme.primary,
                                size: 4.w,
                              ),
                              SizedBox(width: 2.w),
                              Text(
                                'Demo Credentials',
                                style: GoogleFonts.inter(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                  color:
                                      AppTheme.lightTheme.colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 1.h),
                          ..._mockCredentials.entries
                              .map((entry) => Padding(
                                    padding: EdgeInsets.only(bottom: 0.5.h),
                                    child: Text(
                                      '${entry.key} / ${entry.value}',
                                      style: GoogleFonts.inter(
                                        fontSize: 10.sp,
                                        fontWeight: FontWeight.w400,
                                        color: AppTheme.lightTheme.colorScheme
                                            .onPrimaryContainer,
                                      ),
                                    ),
                                  ))
                              .toList(),
                        ],
                      ),
                    ),
                  ],

                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
  
  LoginFormWidget({required Future<void> Function(String email, String password) onLogin, required bool isLoading}) {}
  
  BiometricAuthWidget({required void Function() onBiometricAuth, required bool isVisible}) {}
}