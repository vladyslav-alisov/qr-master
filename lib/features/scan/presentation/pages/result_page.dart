import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/features/scan/presentation/controllers/result_controller.dart';
import 'package:qr_master/features/scan/presentation/widgets/result_action_row.dart';
import 'package:qr_master/features/scan/presentation/widgets/result_detail_card.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class ResultPage extends ConsumerWidget {
  const ResultPage({required this.result, super.key});

  final ScanResult result;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(resultControllerProvider);
    final controller = ref.read(resultControllerProvider.notifier);

    // Listen for showWifiDialog state to show the manual helper
    ref.listen(resultControllerProvider.select((s) => s.showWifiDialog), (previous, next) {
      if (next) {
        _showWifiHelper(context, controller, l10n);
      }
    });

    return Scaffold(
      appBar: AppTabHeader(title: l10n.scanResultTitle),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 32),
            // Success Illustration
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: AppColors.success.withValues(alpha: 0.3), blurRadius: 30, spreadRadius: 10),
                      ],
                    ),
                  ),
                  Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
                    child: const Icon(Icons.check_rounded, color: Colors.white, size: 40),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(l10n.scanSuccessful, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Text(l10n.qrDecodedSuccessfully, style: const TextStyle(color: AppColors.textSecondary, fontSize: 15)),
            const SizedBox(height: 32),

            // Detail Card
            ResultDetailCard(result: result),

            const SizedBox(height: 32),

            // Primary Action Button
            _buildPrimaryButton(context, controller, state, l10n),

            const SizedBox(height: 16),

            // Secondary Action Row
            ResultActionRow(
              onCopy: () {
                controller.copyToClipboard(result.rawValue);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.copiedToClipboard)),
                );
              },
              onShare: () => controller.shareResult(result.rawValue),
              onSave: state.saveSuccess ? null : () => controller.saveToHistory(result),
              isSaved: state.saveSuccess,
            ),

            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }

  Widget _buildPrimaryButton(
    BuildContext context,
    ResultController controller,
    ResultState state,
    AppLocalizations l10n,
  ) {
    String label;
    IconData icon;
    VoidCallback? onPressed;

    switch (result.type) {
      case ScanResultType.url:
        label = l10n.openLink;
        icon = Icons.open_in_new_rounded;
        onPressed = () => controller.openLink(result.actionableValue);
      case ScanResultType.wifi:
        label = l10n.connectToWifi;
        icon = Icons.wifi_rounded;
        onPressed = () => controller.connectToWiFi(result.wifiName ?? '', result.wifiPassword);
      case ScanResultType.contact:
        label = l10n.addToContacts;
        icon = Icons.person_add_rounded;
        onPressed = () => controller.addToContacts(result);
      default:
        label = l10n.openContent;
        icon = Icons.open_in_browser_rounded;
        onPressed = () => controller.openLink(result.actionableValue);
    }

    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: state.isConnecting ? null : onPressed,
        icon: state.isConnecting
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
            : Icon(icon),
        label: Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          shadowColor: AppColors.primary.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
    );
  }

  void _showWifiHelper(BuildContext context, ResultController controller, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            const Icon(Icons.wifi_find_rounded, color: AppColors.primary, size: 48),
            const SizedBox(height: 16),
            Text(l10n.connectManually, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Text(
              l10n.wifiSecurityMessage,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 15),
            ),
            const SizedBox(height: 32),
            _buildStep(1, l10n.wifiStep1),
            _buildStep(2, l10n.wifiStep2(result.wifiName ?? '')),
            _buildStep(3, l10n.wifiStep3),
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FB),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.lock_outline_rounded, size: 20, color: AppColors.textSecondary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.wifiPasswordLabel,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          result.wifiPassword ?? l10n.noPassword,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, letterSpacing: 0.5),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy_rounded, color: AppColors.primary),
                    onPressed: () {
                      controller.copyToClipboard(result.wifiPassword ?? '');
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.copiedToClipboard)),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  controller.hideWifiDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: Text(l10n.gotIt, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            ),
          ],
        ),
      ),
    ).then((_) => controller.hideWifiDialog());
  }

  Widget _buildStep(int number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
            alignment: Alignment.center,
            child: Text(
              '$number',
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(text, style: const TextStyle(fontSize: 15, color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
