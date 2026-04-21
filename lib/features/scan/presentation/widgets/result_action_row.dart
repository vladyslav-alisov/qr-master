import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class ResultActionRow extends StatelessWidget {
  const ResultActionRow({
    required this.onCopy,
    required this.onShare,
    required this.onSave,
    this.isSaved = false,
    super.key,
  });

  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback? onSave;
  final bool isSaved;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _ActionButton(label: l10n.copy, icon: Icons.copy_rounded, onTap: onCopy),
        _ActionButton(label: l10n.share, icon: Icons.share_rounded, onTap: onShare),
        _ActionButton(
          label: isSaved ? l10n.saved : l10n.save,
          icon: isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          onTap: onSave,
          color: isSaved ? AppColors.accent : null,
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.label, required this.icon, this.onTap, this.color});

  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    bool isEnabled = onTap != null;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            height: 90,
            decoration: BoxDecoration(
              color: isEnabled ? Colors.white : Colors.white.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFF1F2F4), width: 1),
              boxShadow: [
                BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4)),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: color ?? (isEnabled ? Colors.black87 : Colors.black26), size: 26),
                const SizedBox(height: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isEnabled ? AppColors.textPrimary : Colors.black26,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
