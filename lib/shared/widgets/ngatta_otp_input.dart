import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import '../../core/theme/app_colors.dart';

class NgattaOtpInput extends StatelessWidget {
  final Function(String) onSubmit;
  final String? errorText;

  const NgattaOtpInput({
    super.key,
    required this.onSubmit,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OtpTextField(
          numberOfFields: 4, // 4-digit as requested
          borderColor: AppColors.inputBorder,
          focusedBorderColor: AppColors.accentBlue,
          showFieldAsBox: true,
          fieldWidth: 60,
          borderRadius: BorderRadius.circular(12),
          borderWidth: 1.5,
          onSubmit: onSubmit,
          textStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryTeal,
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 16),
          Text(
            errorText!,
            style: const TextStyle(color: AppColors.error, fontSize: 14),
          ),
        ],
      ],
    );
  }
}
