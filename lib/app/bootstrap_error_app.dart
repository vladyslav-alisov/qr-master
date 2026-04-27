import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/bootstrap/bootstrap.dart';
import 'package:qr_master/core/constants/app_spacing.dart';
import 'package:qr_master/core/widgets/app_primary_button.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class QrMasterBootstrapErrorApp extends StatefulWidget {
  const QrMasterBootstrapErrorApp({required this.error, super.key});

  final Object error;

  @override
  State<QrMasterBootstrapErrorApp> createState() =>
      _QrMasterBootstrapErrorAppState();
}

class _QrMasterBootstrapErrorAppState extends State<QrMasterBootstrapErrorApp> {
  late Object _error = widget.error;
  bool _isRetrying = false;

  Future<void> _retry() async {
    if (_isRetrying) {
      return;
    }

    setState(() => _isRetrying = true);

    try {
      await bootstrap();
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        _error = error;
        _isRetrying = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;

          return Scaffold(
            body: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.backgroundTop, AppColors.backgroundBottom],
                ),
              ),
              child: SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Lottie.asset(
                            'assets/animations/error.json',
                            width: 260,
                            height: 260,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(height: AppSpacing.xl),
                          Text(
                            l10n.errorUnknown,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: AppSpacing.md),
                          Text(
                            _messageFor(l10n),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(color: AppColors.textSecondary),
                          ),
                          const SizedBox(height: AppSpacing.xxl),
                          AppPrimaryButton(
                            label: l10n.tryAgain,
                            icon: Icons.refresh_rounded,
                            isLoading: _isRetrying,
                            onPressed: _retry,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _messageFor(AppLocalizations l10n) {
    if (!kDebugMode) {
      return l10n.errorUnknown;
    }

    return _error.toString();
  }
}
