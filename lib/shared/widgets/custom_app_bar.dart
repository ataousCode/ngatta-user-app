import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool showLogo;
  final Color backgroundColor;

  const CustomAppBar({
    super.key,
    this.title,
    this.leading,
    this.actions,
    this.showLogo = false,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: showLogo
          ? Image.asset(
              'assets/logo/logo_teal.png',
              height: 24,
              errorBuilder: (context, error, stackTrace) => Text(
                'Ngatta',
                style: TextStyle(
                  color: AppColors.primaryTeal,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            )
          : (title != null
              ? Text(
                  title!,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : null),
      leading: leading,
      actions: actions,
      backgroundColor: backgroundColor,
      elevation: 0,
      centerTitle: showLogo,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
