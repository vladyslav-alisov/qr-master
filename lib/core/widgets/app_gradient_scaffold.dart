import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';

class AppGradientScaffold extends StatelessWidget {
  const AppGradientScaffold({required this.child, super.key, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
          ),
        ),
        child: Stack(
          children: [
            const _BackdropBlob(
              alignment: Alignment.topRight,
              colors: [Color(0xFF14F1D9), Color(0x0014F1D9)],
            ),
            const _BackdropBlob(
              alignment: Alignment.bottomLeft,
              colors: [Color(0x66FFC857), Color(0x00FFC857)],
            ),
            SafeArea(
              child: Padding(
                padding: padding ?? const EdgeInsets.symmetric(horizontal: 24),
                child: child,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackdropBlob extends StatelessWidget {
  const _BackdropBlob({required this.alignment, required this.colors});

  final Alignment alignment;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: IgnorePointer(
        child: Transform.translate(
          offset: Offset(
            alignment.x > 0 ? 90 : -90,
            alignment.y > 0 ? 140 : -140,
          ),
          child: ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: colors),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
