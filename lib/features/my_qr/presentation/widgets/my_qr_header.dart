import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/core/widgets/app_tab_header.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class MyQrHeader extends StatelessWidget implements PreferredSizeWidget {
  const MyQrHeader({
    super.key,
    required this.isSearching,
    required this.searchController,
    required this.onSearchTap,
    required this.onSearchChanged,
    this.bottom,
  });

  final bool isSearching;
  final TextEditingController searchController;
  final VoidCallback onSearchTap;
  final ValueChanged<String> onSearchChanged;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 16 + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppTabHeader(
      title: l10n.myQrCodes,
      titleWidget: isSearching
          ? AnimatedSwitcher(
              duration: const Duration(milliseconds: 180),
              child: TextField(
                key: const ValueKey('my-qr-search'),
                controller: searchController,
                autofocus: true,
                onChanged: onSearchChanged,
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: const Icon(Icons.search_rounded),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadii.lg),
                    borderSide: const BorderSide(color: AppColors.primary),
                  ),
                ),
              ),
            )
          : null,
      trailing: AppHeaderIconButton(icon: isSearching ? Icons.close_rounded : Icons.search_rounded, onTap: onSearchTap),
      bottom: bottom,
    );
  }
}
