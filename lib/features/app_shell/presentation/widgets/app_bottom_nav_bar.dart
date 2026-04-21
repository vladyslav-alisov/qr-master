import 'package:flutter/material.dart';
import 'package:qr_master/app/theme/app_theme.dart';
import 'package:qr_master/features/app_shell/presentation/controllers/home_tab_controller.dart';
import 'package:qr_master/l10n/app_localizations.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    required this.currentTab,
    required this.onTabSelected,
    super.key,
  });

  final HomeTab currentTab;
  final ValueChanged<HomeTab> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 84,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Container(
            height: 74,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Color(0x10000000),
                  blurRadius: 20,
                  offset: Offset(0, -4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: _NavItem(
                    label: AppLocalizations.of(context)!.home,
                    icon: Icons.home_outlined,
                    activeIcon: Icons.home_rounded,
                    isActive: currentTab == HomeTab.home,
                    onTap: () => onTabSelected(HomeTab.home),
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    label: AppLocalizations.of(context)!.scanQr,
                    icon: Icons.qr_code_scanner_outlined,
                    activeIcon: Icons.qr_code_scanner_rounded,
                    isActive: currentTab == HomeTab.scan,
                    onTap: () => onTabSelected(HomeTab.scan),
                  ),
                ),
                const SizedBox(width: 74),
                Expanded(
                  child: _NavItem(
                    label: AppLocalizations.of(context)!.myQrCodes,
                    icon: Icons.folder_open_outlined,
                    activeIcon: Icons.folder_rounded,
                    isActive: currentTab == HomeTab.myCodes,
                    onTap: () => onTabSelected(HomeTab.myCodes),
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    label: AppLocalizations.of(context)!.history,
                    icon: Icons.history_toggle_off_outlined,
                    activeIcon: Icons.history_rounded,
                    isActive: currentTab == HomeTab.history,
                    onTap: () => onTabSelected(HomeTab.history),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: -14,
            child: GestureDetector(
              onTap: () => onTabSelected(HomeTab.create),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: currentTab == HomeTab.create
                      ? AppColors.success
                      : const Color(0xFF7DDC81),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.success.withValues(alpha: 0.32),
                      blurRadius: 20,
                      spreadRadius: 1,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add_rounded,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool isActive;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.primary : const Color(0xFFB5B7BE);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(isActive ? activeIcon : icon, size: 23, color: color),
            const SizedBox(height: 5),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: color,
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
