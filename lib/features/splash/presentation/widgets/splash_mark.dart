import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';

class SplashMark extends StatelessWidget {
  const SplashMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 112,
      height: 112,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.35),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: SizedBox(
          width: 44,
          height: 44,
          child: Wrap(
            spacing: 6,
            runSpacing: 6,
            children: const [
              _LogoPixel(isFilled: false),
              _LogoPixel(isFilled: false),
              _LogoPixel(isFilled: false),
              _LogoPixel(isFilled: true),
            ],
          ),
        ),
      ),
    );
  }
}

class _LogoPixel extends StatelessWidget {
  const _LogoPixel({required this.isFilled});

  final bool isFilled;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 19,
      height: 19,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.white, width: 2.2),
        color: isFilled ? Colors.white : Colors.transparent,
      ),
    );
  }
}
