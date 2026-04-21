import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';

class SplashDecorations extends StatelessWidget {
  const SplashDecorations({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: const [
        Positioned(
          left: -82,
          top: 238,
          child: _SoftCircle(size: 110, color: Color(0x1A7ACBFF)),
        ),
        Positioned(
          left: 16,
          bottom: 56,
          child: _SoftCircle(size: 118, color: Color(0x1877D67E)),
        ),
        Positioned(
          right: 24,
          top: 88,
          child: _SoftCircle(size: 76, color: Color(0x12FFB86C)),
        ),
        Positioned(
          right: -18,
          top: 184,
          child: _SoftCircle(size: 66, color: Color(0x127ACBFF)),
        ),
        Positioned(
          right: -12,
          bottom: 144,
          child: _SoftCircle(size: 86, color: Color(0x10FFB86C)),
        ),
        Positioned(
          left: 68,
          top: 280,
          child: _MiniDot(color: AppColors.accent),
        ),
        Positioned(
          right: 98,
          top: 270,
          child: _MiniDot(color: AppColors.primary),
        ),
        Positioned(
          left: 68,
          top: 430,
          child: _MiniDot(color: AppColors.success),
        ),
        Positioned.fill(child: _OrbitLines()),
      ],
    );
  }
}

class _SoftCircle extends StatelessWidget {
  const _SoftCircle({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _MiniDot extends StatelessWidget {
  const _MiniDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _OrbitLines extends StatelessWidget {
  const _OrbitLines();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(painter: _OrbitPainter(), size: Size.infinite),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x147ACBFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final firstRect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height * 0.49),
      width: size.width * 1.08,
      height: size.height * 0.52,
    );

    final secondRect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height * 0.52),
      width: size.width * 1.14,
      height: size.height * 0.62,
    );

    canvas.drawArc(firstRect, 0.15, 3.1, false, paint);
    canvas.drawArc(secondRect, 3.3, 2.8, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
