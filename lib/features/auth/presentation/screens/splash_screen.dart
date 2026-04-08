import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/ngatta_button.dart';
import '../../../../core/theme/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      'title': 'Ngatta',
      'subtitle': 'Your Journey, Your Way.',
      'description': 'Safe • Fast • Local',
      'icon': Icons.directions_car,
    },
    {
      'title': 'Reliable Rides',
      'subtitle': 'The pulse of Bamako.',
      'description': 'Request a car or moto in seconds.',
      'icon': Icons.two_wheeler,
    },
    {
      'title': 'Fair Pricing',
      'subtitle': 'Transparent & Affordable.',
      'description': 'Fixed prices in FCFA, no surprises.',
      'icon': Icons.payments,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      backgroundColor: Colors.white,
      padding: EdgeInsets.zero,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            onPageChanged: (index) => setState(() => _currentPage = index),
            itemCount: _onboardingData.length,
            itemBuilder: (context, index) => _buildPage(index),
          ),
          
          Positioned(
            bottom: 60,
            left: 24,
            right: 24,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _onboardingData.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? AppColors.primaryTeal
                            : AppColors.inputBorder,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                NgattaButton.accent(
                  text: 'Get Started',
                  icon: Icons.arrow_forward,
                  onPressed: () => context.go('/login'),
                ),
                const SizedBox(height: 24),
                const Text(
                  'BAMAKO • MALI',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textSecondary,
                    letterSpacing: 2.0,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(int index) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Brand Identity
        Text(
          _onboardingData[index]['title']!,
          style: const TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryTeal,
            letterSpacing: -1.5,
          ),
        ),
        const SizedBox(height: 16),
        
        // Logo Placeholder
        Container(
          width: 180,
          height: 180,
          decoration: BoxDecoration(
            color: AppColors.primaryTeal,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Center(
            child: Icon(
              _onboardingData[index]['icon'] as IconData,
              size: 80,
              color: Colors.white,
            ),
          ),
        ),
        
        const SizedBox(height: 48),
        Text(
          _onboardingData[index]['subtitle']!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          _onboardingData[index]['description']!,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 16,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 100), // Space for bottom content
      ],
    );
  }
}
