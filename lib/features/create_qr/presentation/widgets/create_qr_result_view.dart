import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/features/create_qr/presentation/controllers/create_qr_controller.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/result_action_card.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class CreateQrResultView extends ConsumerWidget {
  const CreateQrResultView({super.key, required this.value, required this.isSaving, required this.isSaved});

  final String value;
  final bool isSaving;
  final bool isSaved;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(createQrControllerProvider.notifier);

    return Scaffold(
      appBar: AppTabHeader(
        title: l10n.createQrCodeTitle,
        trailing: AppHeaderIconButton(icon: Icons.close_rounded, onTap: controller.reset),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.success,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: AppColors.success.withValues(alpha: 0.38), blurRadius: 28, spreadRadius: 8),
                ],
              ),
              child: const Icon(Icons.check_rounded, color: Colors.white, size: 44),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.qrCodeReady,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 28),
            Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 286),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppRadii.xl),
                border: Border.all(color: AppColors.primary, width: 1.4),
              ),
              child: AspectRatio(
                aspectRatio: 1,
                child: QrImageView(
                  data: value,
                  backgroundColor: AppColors.surface,
                  eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: Colors.black),
                  dataModuleStyle: const QrDataModuleStyle(
                    dataModuleShape: QrDataModuleShape.square,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 34),
            Row(
              children: [
                Expanded(
                  child: ResultActionCard(
                    icon: Icons.share_rounded,
                    label: l10n.share,
                    onTap: controller.shareGeneratedQr,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ResultActionCard(
                    icon: isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    label: isSaved
                        ? l10n.saved
                        : isSaving
                        ? l10n.saving
                        : l10n.save,
                    onTap: isSaved || isSaving
                        ? null
                        : () {
                            final state = ref.read(createQrControllerProvider);
                            final type = state.generatedType ?? state.selectedType;
                            final fallbackTitle = switch (type) {
                              CreateQrType.url => l10n.urlLabel,
                              CreateQrType.text => l10n.textLabel,
                              CreateQrType.contact => l10n.contactLabel,
                              CreateQrType.wifi => l10n.wifiLabel,
                            };
                            controller.saveGeneratedQr(fallbackTitle: fallbackTitle);
                          },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
