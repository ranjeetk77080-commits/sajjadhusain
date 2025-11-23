import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

/// Skeleton loading card for news feed
class SkeletonCardWidget extends StatefulWidget {
  const SkeletonCardWidget({super.key});

  @override
  State<SkeletonCardWidget> createState() => _SkeletonCardWidgetState();
}

class _SkeletonCardWidgetState extends State<SkeletonCardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat(reverse: true);
    _animation = Tween<double>(begin: 0.3, end: 0.7).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: EdgeInsets.all(3.w),
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 8.w,
                      height: 8.w,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface
                            .withValues(alpha: _animation.value * 0.3),
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 30.w,
                            height: 1.5.h,
                            decoration: BoxDecoration(
                              color: colorScheme.onSurface
                                  .withValues(alpha: _animation.value * 0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          SizedBox(height: 0.5.h),
                          Container(
                            width: 20.w,
                            height: 1.h,
                            decoration: BoxDecoration(
                              color: colorScheme.onSurface
                                  .withValues(alpha: _animation.value * 0.3),
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 1.h),
                Container(
                  width: double.infinity,
                  height: 2.h,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurface
                        .withValues(alpha: _animation.value * 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 0.5.h),
                Container(
                  width: 70.w,
                  height: 2.h,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurface
                        .withValues(alpha: _animation.value * 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 1.h),
                Container(
                  width: double.infinity,
                  height: 1.5.h,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurface
                        .withValues(alpha: _animation.value * 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 0.5.h),
                Container(
                  width: double.infinity,
                  height: 1.5.h,
                  decoration: BoxDecoration(
                    color: colorScheme.onSurface
                        .withValues(alpha: _animation.value * 0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                SizedBox(height: 1.h),
                Row(
                  children: [
                    Container(
                      width: 15.w,
                      height: 2.5.h,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface
                            .withValues(alpha: _animation.value * 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Container(
                      width: 20.w,
                      height: 2.5.h,
                      decoration: BoxDecoration(
                        color: colorScheme.onSurface
                            .withValues(alpha: _animation.value * 0.3),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
