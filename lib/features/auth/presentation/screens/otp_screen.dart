import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/ngatta_button.dart';
import '../../../../shared/widgets/ngatta_otp_input.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../providers/auth_service.dart';
import 'login_screen.dart';
import '../../../../core/services/storage_service.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  bool _isLoading = false;
  bool _isResending = false;
  String _enteredCode = '';

  Future<void> _verifyOtp(String code) async {
    final phoneNumber = ref.read(phoneProvider);
    if (phoneNumber.isEmpty || code.length < 4) return;

    setState(() => _isLoading = true);

    final data = await ref.read(authServiceProvider).verifyOtp(phoneNumber, code);

    setState(() => _isLoading = false);

    if (data != null) {
      // Save tokens
      final storage = ref.read(storageProvider);
      await storage.saveTokens(
        accessToken: data['accessToken'],
        refreshToken: data['refreshToken'],
      );
      
      if (mounted) context.go('/home');
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Invalid or expired OTP. Please try again.'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  Future<void> _resendOtp() async {
    final phoneNumber = ref.read(phoneProvider);
    if (phoneNumber.isEmpty) return;

    setState(() => _isResending = true);

    final success = await ref.read(authServiceProvider).requestOtp(phoneNumber);

    setState(() => _isResending = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            success ? 'A new code has been sent to $phoneNumber' : 'Failed to resend. Please wait 60 seconds.',
          ),
          backgroundColor: success ? AppColors.primaryTeal : AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: CustomAppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 24),
          const Text(
            'Verification',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Enter the 4-digit code sent to\n${ref.watch(phoneProvider)}',
            style: const TextStyle(
              fontSize: 16,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          
          const SizedBox(height: 48),
          
          // 4-Digit OTP Input
          Center(
            child: NgattaOtpInput(
              onSubmit: (code) {
                setState(() => _enteredCode = code);
                _verifyOtp(code);
              },
            ),
          ),
          
          const SizedBox(height: 32),
          
          if (_isLoading)
            const Center(child: CircularProgressIndicator())
          else ...[
            // Resend Timer/Button
            Center(
              child: Column(
                children: [
                  const Text(
                    "Didn't receive a code?",
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  _isResending
                      ? const Padding(
                          padding: EdgeInsets.symmetric(vertical: 8.0),
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : TextButton(
                          onPressed: _resendOtp,
                          child: const Text(
                            'Resend Code',
                            style: TextStyle(
                              color: AppColors.primaryTeal,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                ],
              ),
            ),
          ],
          
          const Spacer(),
          
          NgattaButton.accent(
            text: 'Verify',
            isLoading: _isLoading,
            onPressed: _enteredCode.length == 4 ? () => _verifyOtp(_enteredCode) : null,
          ),
          const SizedBox(height: 48),
        ],
      ),
    );
  }
}

