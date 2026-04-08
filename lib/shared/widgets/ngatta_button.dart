import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

enum NgattaButtonType { primary, accent, ghost }

class NgattaButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final NgattaButtonType type;
  final IconData? icon;

  const NgattaButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.type = NgattaButtonType.accent,
    this.icon,
  });

  const NgattaButton.primary({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
  }) : type = NgattaButtonType.primary;

  const NgattaButton.accent({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
  }) : type = NgattaButtonType.accent;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _getBackgroundColor();
    final foregroundColor = _getForegroundColor();

    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      child: isLoading
          ? SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: foregroundColor,
              ),
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(text),
                if (icon != null) ...[
                  const SizedBox(width: 8),
                  Icon(icon, size: 20),
                ],
              ],
            ),
    );
  }

  Color _getBackgroundColor() {
    switch (type) {
      case NgattaButtonType.primary:
        return AppColors.primaryTeal;
      case NgattaButtonType.accent:
        return AppColors.accentBlue;
      case NgattaButtonType.ghost:
        return Colors.transparent;
    }
  }

  Color _getForegroundColor() {
    switch (type) {
      case NgattaButtonType.primary:
      case NgattaButtonType.accent:
        return Colors.white;
      case NgattaButtonType.ghost:
        return AppColors.primaryTeal;
    }
  }
}
