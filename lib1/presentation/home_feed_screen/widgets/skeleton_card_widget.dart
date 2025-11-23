import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class SkeletonCardWidget extends StatefulWidget {
  const SkeletonCardWidget({Key? key}) : super(key: key);

  @override
  State<SkeletonCardWidget> createState() => _SkeletonCardWidgetState();
}

class _SkeletonCardWidgetState extends State<SkeletonCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = Tween<double>(
      begin: 0.3,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    _animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSkeletonHeader(),
                  SizedBox(height: 1.h),
                  _buildSkeletonTitle(),
                  SizedBox(height: 1.h),
                  _buildSkeletonSummary(),
                  SizedBox(height: 1.5.h),
                  _buildSkeletonMetadata(),
                  SizedBox(height: 1.h),
                  _buildSkeletonChips(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildSkeletonHeader() {
    return Row(
      children: [
        _buildSkeletonBox(width: 25.w, height: 3.h),
        const Spacer(),
        _buildSkeletonBox(width: 15.w, height: 2.h),
      ],
    );
  }

  Widget _buildSkeletonTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSkeletonBox(width: 90.w, height: 2.5.h),
        SizedBox(height: 0.5.h),
        _buildSkeletonBox(width: 70.w, height: 2.5.h),
      ],
    );
  }

  Widget _buildSkeletonSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSkeletonBox(width: 95.w, height: 2.h),
        SizedBox(height: 0.5.h),
        _buildSkeletonBox(width: 85.w, height: 2.h),
        SizedBox(height: 0.5.h),
        _buildSkeletonBox(width: 60.w, height: 2.h),
      ],
    );
  }

  Widget _buildSkeletonMetadata() {
    return Column(
      children: [
        Row(
          children: [
            _buildSkeletonBox(width: 4.w, height: 2.h),
            SizedBox(width: 2.w),
            _buildSkeletonBox(width: 50.w, height: 2.h),
          ],
        ),
        SizedBox(height: 0.5.h),
        Row(
          children: [
            _buildSkeletonBox(width: 4.w, height: 2.h),
            SizedBox(width: 2.w),
            _buildSkeletonBox(width: 45.w, height: 2.h),
          ],
        ),
      ],
    );
  }

  Widget _buildSkeletonChips() {
    return Row(
      children: [
        _buildSkeletonBox(width: 20.w, height: 3.h, borderRadius: 12),
        SizedBox(width: 2.w),
        _buildSkeletonBox(width: 25.w, height: 3.h, borderRadius: 12),
        SizedBox(width: 2.w),
        _buildSkeletonBox(width: 18.w, height: 3.h, borderRadius: 12),
      ],
    );
  }

  Widget _buildSkeletonBox({
    required double width,
    required double height,
    double borderRadius = 4,
  }) {
    return Opacity(
      opacity: _animation.value,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppTheme.border.withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
    );
  }
}
