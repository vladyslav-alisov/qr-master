import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/localization/locale_provider.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class HomeHeader extends ConsumerWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(localeProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.welcomeUser,
                style: Theme.of(
                  context,
                ).textTheme.headlineLarge?.copyWith(fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.8),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.manageYourQr,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        PopupMenuButton<Locale>(
          initialValue: currentLocale,
          icon: const Icon(Icons.language, color: AppColors.primary),
          onSelected: (locale) {
            ref.read(localeProvider.notifier).setLocale(locale);
          },
          itemBuilder: (context) => [
            PopupMenuItem(value: const Locale('en'), child: Text(l10n.english)),
            PopupMenuItem(value: const Locale('ru'), child: Text(l10n.russian)),
          ],
        ),
      ],
    );
  }
}
