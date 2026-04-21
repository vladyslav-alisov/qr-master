import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';

class LoadingDots extends StatefulWidget {
  const LoadingDots({super.key});

  @override
  State<LoadingDots> createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<LoadingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final delay = index * 0.15;
        return _AnimatedDot(
          animation: CurvedAnimation(
            parent: _controller,
            curve: Interval(delay, delay + 0.7, curve: Curves.easeInOut),
          ),
          index: index,
        );
      }),
    );
  }
}

class _AnimatedDot extends StatelessWidget {
  const _AnimatedDot({required this.animation, required this.index});

  final Animation<double> animation;
  final int index;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final double t = animation.value;
        final double dy = -(math.sin(t * math.pi) * 8).clamp(0.0, 8.0);
        final double opacity = 0.4 + (0.6 * math.sin(t * math.pi)).clamp(0.0, 0.6);

        return Container(
          width: 8,
          height: 8,
          margin: EdgeInsets.only(right: index == 2 ? 0 : 8),
          transform: Matrix4.translationValues(0, dy, 0),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: opacity),
            shape: BoxShape.circle,
            boxShadow: dy < -2 ? [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.15),
                blurRadius: 4,
                offset: const Offset(0, 4),
              ),
            ] : null,
          ),
        );
      },
    );
  }
}
