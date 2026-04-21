import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/history/domain/entities/qr_scan.dart';
import 'package:qr_master/features/history/presentation/controllers/history_controller.dart';
import 'package:qr_master/features/history/presentation/widgets/delete_record_confirmation_dialog.dart';
import 'package:qr_master/features/scan/domain/scan_result.dart';
import 'package:qr_master/features/scan/presentation/widgets/result_detail_card.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class HistoryDetailPage extends ConsumerWidget {
  const HistoryDetailPage({required this.item, super.key});

  final QrScan item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(historyControllerProvider.notifier);
    final scanResult = ScanResult.fromHistory(item);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.qrDetails,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.black87),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          children: [
            Container(
              width: 200,
              height: 200,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.primary, width: 1.4),
              ),
              child: QrImageView(
                data: item.rawValue,
                backgroundColor: Colors.white,
                eyeStyle: const QrEyeStyle(
                  eyeShape: QrEyeShape.square,
                  color: Colors.black,
                ),
                dataModuleStyle: const QrDataModuleStyle(
                  dataModuleShape: QrDataModuleShape.square,
                  color: Colors.black,
                ),
              ),
            ),
            const SizedBox(height: 32),
            ResultDetailCard(result: scanResult),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: ElevatedButton.icon(
                      onPressed: () => controller.shareItem(item),
                      icon: const Icon(Icons.share_rounded),
                      label: Text(
                        l10n.share,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 2,
                        shadowColor: AppColors.primary.withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 60,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        final shouldDelete = await confirmRecordDeletion(
                          context: context,
                          title: l10n.deleteRecord,
                          message: l10n.deleteRecordMessage(l10n.thisHistoryRecord),
                        );

                        if (shouldDelete) {
                          controller.deleteItem(item.id);
                          if (context.mounted) {
                            context.pop();
                          }
                        }
                      },
                      icon: const Icon(Icons.delete_outline_rounded),
                      label: Text(
                        l10n.delete,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.destructive,
                        side: const BorderSide(color: AppColors.destructive),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}
