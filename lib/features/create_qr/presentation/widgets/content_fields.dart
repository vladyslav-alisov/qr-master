import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/create_qr/presentation/controllers/create_qr_controller.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/field_label.dart';
import 'package:qr_master/features/create_qr/presentation/widgets/qr_input_field.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class ContentFields extends StatelessWidget {
  const ContentFields({
    super.key,
    required this.selectedType,
    required this.primaryController,
    required this.secondaryController,
    required this.tertiaryController,
    required this.onSubmitted,
  });

  final CreateQrType selectedType;
  final TextEditingController primaryController;
  final TextEditingController secondaryController;
  final TextEditingController tertiaryController;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: switch (selectedType) {
        CreateQrType.url => [
          FieldLabel(l10n.websiteUrl),
          const SizedBox(height: 14),
          QrInputField(
            controller: primaryController,
            hintText: 'https://example.com',
            icon: Icons.link_rounded,
            keyboardType: TextInputType.url,
            onSubmitted: onSubmitted,
          ),
        ],
        CreateQrType.text => [
          FieldLabel(l10n.textLabel),
          const SizedBox(height: 14),
          QrInputField(
            controller: primaryController,
            hintText: l10n.textHint,
            icon: Icons.notes_rounded,
            keyboardType: TextInputType.multiline,
            minLines: 4,
            maxLines: 6,
          ),
        ],
        CreateQrType.contact => [
          FieldLabel(l10n.contactInfo),
          const SizedBox(height: 14),
          QrInputField(
            controller: primaryController,
            hintText: l10n.contactNameHint,
            icon: Icons.person_rounded,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          QrInputField(
            controller: secondaryController,
            hintText: l10n.contactPhoneHint,
            icon: Icons.phone_rounded,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          QrInputField(
            controller: tertiaryController,
            hintText: l10n.contactEmailHint,
            icon: Icons.email_rounded,
            keyboardType: TextInputType.emailAddress,
            onSubmitted: onSubmitted,
          ),
        ],
        CreateQrType.wifi => [
          FieldLabel(l10n.wifiNetwork),
          const SizedBox(height: 14),
          QrInputField(
            controller: primaryController,
            hintText: l10n.wifiNameHint,
            icon: Icons.wifi_rounded,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 12),
          QrInputField(
            controller: secondaryController,
            hintText: l10n.wifiPasswordHint,
            icon: Icons.lock_rounded,
            textInputAction: TextInputAction.done,
            onSubmitted: onSubmitted,
          ),
          const SizedBox(height: 10),
          Text(
            l10n.wifiSecurityDefault,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
              height: 1.3,
            ),
          ),
        ],
      },
    );
  }
}
