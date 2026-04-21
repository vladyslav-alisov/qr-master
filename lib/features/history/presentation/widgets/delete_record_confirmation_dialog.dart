import 'package:flutter/material.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class DeleteRecordConfirmationDialog extends StatelessWidget {
  const DeleteRecordConfirmationDialog({
    required this.title,
    required this.message,
    this.cancelLabel,
    this.confirmLabel,
    super.key,
  });

  final String title;
  final String message;
  final String? cancelLabel;
  final String? confirmLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(cancelLabel ?? l10n.cancel)),
        TextButton(onPressed: () => Navigator.of(context).pop(true), child: Text(confirmLabel ?? l10n.delete)),
      ],
    );
  }
}

Future<bool> confirmRecordDeletion({
  required BuildContext context,
  required String title,
  required String message,
  String? cancelLabel,
  String? confirmLabel,
}) async {
  final shouldDelete = await showDialog<bool>(
    context: context,
    builder: (context) => DeleteRecordConfirmationDialog(
      title: title,
      message: message,
      cancelLabel: cancelLabel,
      confirmLabel: confirmLabel,
    ),
  );

  return shouldDelete ?? false;
}
