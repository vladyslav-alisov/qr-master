import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_master/app/router/app_router.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/services/ad_mob_service.dart';
import 'package:qr_master/core/services/apphud_service.dart';
import 'package:qr_master/core/services/usage_limit_service.dart';
import 'package:qr_master/core/widgets/ad_loading_overlay.dart';
import 'package:qr_master/core/widgets/app_primary_button.dart';
import 'package:qr_master/features/app_shell/presentation/controllers/home_tab_controller.dart';
import 'package:qr_master/features/create_qr/presentation/controllers/create_qr_controller.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/content_type_chip.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/content_fields.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/color_dot.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class CreateQrForm extends ConsumerWidget {
  const CreateQrForm({
    super.key,
    required this.primaryController,
    required this.secondaryController,
    required this.tertiaryController,
  });

  final TextEditingController primaryController;
  final TextEditingController secondaryController;
  final TextEditingController tertiaryController;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(createQrControllerProvider);
    final controller = ref.read(createQrControllerProvider.notifier);

    return Scaffold(
      appBar: AppTabHeader(
        title: l10n.createQrCodeTitle,
        trailing: AppHeaderIconButton(
          icon: Icons.close_rounded,
          onTap: () {
            ref.read(homeTabControllerProvider.notifier).setTab(HomeTab.home);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.contentType,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ContentTypeChip(
                    label: l10n.urlLabel,
                    icon: Icons.link_rounded,
                    isActive: state.selectedType == CreateQrType.url,
                    onTap: () => _selectType(ref, CreateQrType.url),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ContentTypeChip(
                    label: l10n.textLabel,
                    icon: Icons.text_fields_rounded,
                    isActive: state.selectedType == CreateQrType.text,
                    onTap: () => _selectType(ref, CreateQrType.text),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ContentTypeChip(
                    label: l10n.contactLabel,
                    icon: Icons.person_rounded,
                    isActive: state.selectedType == CreateQrType.contact,
                    onTap: () => _selectType(ref, CreateQrType.contact),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            WideContentTypeChip(
              label: l10n.wifiLabel,
              icon: Icons.wifi_rounded,
              isActive: state.selectedType == CreateQrType.wifi,
              onTap: () => _selectType(ref, CreateQrType.wifi),
            ),
            const SizedBox(height: 28),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 1000),
              child: ContentFields(
                key: ValueKey(state.selectedType),
                selectedType: state.selectedType,
                primaryController: primaryController,
                secondaryController: secondaryController,
                tertiaryController: tertiaryController,
                onSubmitted: () =>
                    _handleGenerate(context, state, controller, l10n, ref),
              ),
            ),
            const SizedBox(height: 28),
            Text(
              l10n.designOptions,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontSize: 16),
            ),
            const SizedBox(height: 14),
            GestureDetector(
              onTap: () {
                _handlePremiumFeature(context, ref);
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  boxShadow: const [AppShadows.card],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.color,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const ColorDot(color: Colors.black),
                        const SizedBox(width: 12),
                        const ColorDot(color: AppColors.primary),
                        const SizedBox(width: 12),
                        const ColorDot(color: AppColors.success),
                        const SizedBox(width: 12),
                        const ColorDot(color: AppColors.accent),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l10n.addLogo,
                            style: const TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          l10n.proFeature,
                          style: const TextStyle(
                            color: Color(0xFF9EA2AA),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            AppPrimaryButton(
              label: state.isGenerating
                  ? l10n.generating
                  : l10n.generateQrCodeButton,
              isLoading: state.isGenerating,
              onPressed: state.isGenerating
                  ? null
                  : () =>
                        _handleGenerate(context, state, controller, l10n, ref),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePremiumFeature(
    BuildContext context,
    WidgetRef ref,
  ) async {
    // Check subscription status – show paywall for non-premium users.
    final hasPremium = await ApphudService.hasPremiumAccess();
    if (!hasPremium) {
      if (!context.mounted) return;
      // Push the paywall; 'true' is returned if the user subscribed.
      final subscribed =
          await context.pushNamed<bool>(AppRoute.paywall.name) ?? false;
      // Invalidate the cached status so all dependants refresh.
      ref.invalidate(subscriptionStatusProvider);
      if (!subscribed) return; // User dismissed without subscribing
      if (!context.mounted) return;
    }
  }

  Future<void> _handleGenerate(
    BuildContext context,
    CreateQrState state,
    CreateQrController controller,
    AppLocalizations l10n,
    WidgetRef ref,
  ) async {
    String? error;
    final primary = primaryController.text.trim();
    final secondary = secondaryController.text.trim();
    final tertiary = tertiaryController.text.trim();

    switch (state.selectedType) {
      case CreateQrType.url:
        if (primary.isEmpty) error = l10n.errorEnterUrl;
        break;
      case CreateQrType.text:
        if (primary.isEmpty) error = l10n.errorEnterText;
        break;
      case CreateQrType.contact:
        if (primary.isEmpty && secondary.isEmpty && tertiary.isEmpty) {
          error = l10n.errorEnterContact;
        }
        break;
      case CreateQrType.wifi:
        if (primary.isEmpty) error = l10n.errorEnterWifi;
        break;
    }

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.all(24),
        ),
      );
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();

    final isAllowed = await ref
        .read(usageLimitServiceProvider)
        .consumeIfAllowed(UsageLimitAction.create);

    if (!isAllowed) {
      if (!context.mounted) return;
      await context.pushNamed<bool>(AppRoute.paywall.name);
      ref.invalidate(subscriptionStatusProvider);
      return;
    }

    if (!context.mounted) {
      return;
    }

    await _showPreResultInterstitialIfNeeded(context, ref);

    await controller.generateQr(
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
    );
  }

  Future<void> _showPreResultInterstitialIfNeeded(
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      final shouldShowAds = await ref.read(adsEnabledProvider.future);

      if (!shouldShowAds) {
        return;
      }

      if (!context.mounted) {
        return;
      }

      await showAdLoadingOverlay(
        context: context,
        action: () => ref.read(adMobServiceProvider).showInterstitialAd(),
      );
    } catch (_) {
      // Ad display should never block QR creation.
    }
  }

  void _selectType(WidgetRef ref, CreateQrType type) {
    if (ref.read(createQrControllerProvider).selectedType == type) {
      return;
    }

    primaryController.clear();
    secondaryController.clear();
    tertiaryController.clear();
    FocusManager.instance.primaryFocus?.unfocus();
    ref.read(createQrControllerProvider.notifier).selectType(type);
  }
}
