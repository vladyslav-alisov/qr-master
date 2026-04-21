import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class OnboardingIllustration extends StatelessWidget {
  const OnboardingIllustration({required this.index, super.key});

  final int index;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final labels = switch (index) {
      0 => (l10n.scan, Icons.qr_code_scanner_rounded),
      1 => (l10n.history, Icons.history_rounded),
      _ => (l10n.create, Icons.auto_awesome_rounded),
    };

    return AspectRatio(
      aspectRatio: 0.92,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(36),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.white.withValues(alpha: 0.16), Colors.white.withValues(alpha: 0.04)],
              ),
              border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: DecoratedBox(
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(30)),
                child: Stack(
                  children: [
                    Positioned(
                      left: 18,
                      right: 18,
                      top: 22,
                      child: _AppChrome(label: labels.$1, icon: labels.$2),
                    ),
                    const Positioned.fill(child: Center(child: _ScannerStage())),
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 20,
                      child: Row(
                        children: List.generate(
                          3,
                          (cardIndex) => Expanded(
                            child: Padding(
                              padding: EdgeInsets.only(right: cardIndex == 2 ? 0 : 10),
                              child: _ActionTile(isAccent: cardIndex == index),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 16,
            top: 30,
            child: _FloatingBadge(icon: Icons.workspace_premium_rounded, label: index == 2 ? 'Premium' : 'Fast'),
          ),
          Positioned(
            left: 18,
            bottom: 36,
            child: _FloatingBadge(icon: Icons.file_download_done_rounded, label: l10n.ready),
          ),
        ],
      ),
    );
  }
}

class _AppChrome extends StatelessWidget {
  const _AppChrome({required this.label, required this.icon});

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(color: AppColors.textPrimary, borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: AppColors.primary),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              Text(AppLocalizations.of(context)!.appTitle, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
      ],
    );
  }
}

class _ScannerStage extends StatelessWidget {
  const _ScannerStage();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 210,
      height: 210,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [AppColors.primary.withValues(alpha: 0.14), AppColors.primary.withValues(alpha: 0)],
              ),
            ),
          ),
          Container(
            width: 168,
            height: 168,
            decoration: BoxDecoration(color: const Color(0xFFF4FAFD), borderRadius: BorderRadius.circular(32)),
            child: Stack(
              children: const [
                _ScannerCorner(alignment: Alignment.topLeft),
                _ScannerCorner(alignment: Alignment.topRight),
                _ScannerCorner(alignment: Alignment.bottomLeft),
                _ScannerCorner(alignment: Alignment.bottomRight),
                Center(child: _QrGlyph()),
              ],
            ),
          ),
          Positioned(
            top: 84,
            child: Container(
              width: 188,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(99),
                boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.45), blurRadius: 12)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScannerCorner extends StatelessWidget {
  const _ScannerCorner({required this.alignment});

  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: alignment,
      child: SizedBox(width: 34, height: 34, child: CustomPaint(painter: _CornerPainter(alignment))),
    );
  }
}

class _CornerPainter extends CustomPainter {
  _CornerPainter(this.alignment);

  final Alignment alignment;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryDark
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final isTop = alignment.y < 0;
    final isLeft = alignment.x < 0;

    final horizontalStart = Offset(isLeft ? size.width : 0, 2);
    final horizontalEnd = Offset(isLeft ? 2 : size.width - 2, 2);
    final verticalStart = Offset(2, isTop ? size.height : 0);
    final verticalEnd = Offset(2, isTop ? 2 : size.height - 2);

    canvas.save();
    canvas.translate(isLeft ? 0 : size.width, isTop ? 0 : size.height);
    canvas.scale(isLeft ? 1 : -1, isTop ? 1 : -1);

    path
      ..moveTo(horizontalStart.dx, horizontalStart.dy)
      ..lineTo(horizontalEnd.dx, horizontalEnd.dy)
      ..moveTo(verticalStart.dx, verticalStart.dy)
      ..lineTo(verticalEnd.dx, verticalEnd.dy);

    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CornerPainter oldDelegate) {
    return oldDelegate.alignment != alignment;
  }
}

class _QrGlyph extends StatelessWidget {
  const _QrGlyph();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(
        9,
        (index) => Container(
          width: index.isEven ? 20 : 12,
          height: index % 3 == 0 ? 20 : 12,
          decoration: BoxDecoration(
            color: index.isEven ? AppColors.textPrimary : AppColors.primary,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.isAccent});

  final bool isAccent;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 54,
      decoration: BoxDecoration(
        color: isAccent ? AppColors.textPrimary : AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(18),
      ),
    );
  }
}

class _FloatingBadge extends StatelessWidget {
  const _FloatingBadge({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.textPrimary),
            const SizedBox(width: 8),
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
