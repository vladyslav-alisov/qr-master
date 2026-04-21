import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_master/app/theme/app_theme.dart';

class AppTabHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppTabHeader({required this.title, super.key, this.titleWidget, this.trailing, this.bottom});

  final String title;
  final Widget? titleWidget;
  final Widget? trailing;
  final PreferredSizeWidget? bottom;

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight + 16 + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      titleSpacing: 24,
      toolbarHeight: kToolbarHeight + 16,
      title: titleWidget ??
          Text(
            title,
            style: GoogleFonts.inter(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              height: 1.0,
              letterSpacing: -0.5,
              color: AppColors.textPrimary,
            ),
          ),
      actions: trailing != null ? [Padding(padding: const EdgeInsets.only(right: 24), child: trailing!)] : null,
      bottom: bottom,
    );
  }
}

class AppHeaderIconButton extends StatelessWidget {
  const AppHeaderIconButton({required this.icon, required this.onTap, super.key});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(color: AppColors.controlMuted, shape: BoxShape.circle),
        child: Icon(icon, color: AppColors.textPrimary),
      ),
    );
  }
}
