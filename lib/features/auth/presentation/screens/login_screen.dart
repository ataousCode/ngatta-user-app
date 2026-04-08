import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/ngatta_button.dart';
import '../../../../shared/widgets/mali_phone_input.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/auth_service.dart';

final phoneProvider = StateProvider<String>((ref) => '');

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phoneController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _handleContinue() async {
    final phone = _phoneController.text.replaceAll(' ', '');
    if (phone.isEmpty) return;

    setState(() => _isLoading = true);
    
    final fullPhone = '+223$phone';
    final success = await ref.read(authServiceProvider).requestOtp(fullPhone);
    
    setState(() => _isLoading = false);

    if (success) {
      ref.read(phoneProvider.notifier).state = fullPhone;
      if (mounted) context.go('/otp');
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to request OTP. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            
            // Header
            const Text(
              'Ngatta',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppColors.primaryTeal,
                letterSpacing: -1,
              ),
            ),
            const SizedBox(height: 48),
            
            const Text(
              "Welcome to Bamako's Pulse",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Enter your phone number to get moving\nwith Ngatta.',
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
                height: 1.5,
              ),
            ),
            
            const SizedBox(height: 48),
            
            // Phone Input
            MaliPhoneInput(
              controller: _phoneController,
              label: 'Phone Number',
            ),
            
            const SizedBox(height: 12),
            
            // Continue Button
            NgattaButton.accent(
              text: 'Continue',
              icon: Icons.arrow_forward,
              isLoading: _isLoading,
              onPressed: _handleContinue,
            ),
            
            const SizedBox(height: 100),
            
            // Footer Links
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {},
                    child: const Text('Help', style: TextStyle(color: AppColors.primaryTeal)),
                  ),
                  const SizedBox(width: 24),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Terms of Service', style: TextStyle(color: AppColors.primaryTeal)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.0),
                child: Text(
                  'By continuing, you agree that Ngatta or its representatives may contact you by email, phone, or SMS.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
