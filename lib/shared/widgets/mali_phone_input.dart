import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class MaliPhoneInput extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final String? errorText;

  const MaliPhoneInput({
    super.key,
    required this.controller,
    this.label,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label!.toUpperCase(),
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
        ],
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: errorText != null ? AppColors.error : AppColors.inputBorder,
                width: 1,
              ),
            ),
          ),
          child: Row(
            children: [
              // Mali Flag & Prefix
              const Padding(
                padding: EdgeInsets.only(right: 12.0, bottom: 8),
                child: Row(
                  children: [
                    Text('🇲🇱', style: TextStyle(fontSize: 24)),
                    SizedBox(width: 8),
                    Text(
                      '+223',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(Icons.arrow_drop_down, color: Colors.grey),
                  ],
                ),
              ),
              Container(
                height: 32,
                width: 1,
                color: AppColors.inputBorder,
                margin: const EdgeInsets.only(right: 16, bottom: 8),
              ),
              // Phone Input
              Expanded(
                child: TextFormField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  style: const TextStyle(
                    fontSize: 18,
                    letterSpacing: 2,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: const InputDecoration(
                    hintText: '00 00 00 00',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.only(bottom: 8),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (errorText != null) ...[
          const SizedBox(height: 8),
          Text(
            errorText!,
            style: const TextStyle(color: AppColors.error, fontSize: 12),
          ),
        ],
      ],
    );
  }
}
