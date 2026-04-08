import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/ride_option_card.dart';
import '../../../../shared/widgets/ngatta_button.dart';
import '../../../../core/theme/app_colors.dart';

class RideSelectionScreen extends StatefulWidget {
  const RideSelectionScreen({super.key});

  @override
  State<RideSelectionScreen> createState() => _RideSelectionScreenState();
}

class _RideSelectionScreenState extends State<RideSelectionScreen> {
  String selectedType = 'car';

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      padding: EdgeInsets.zero,
      appBar: CustomAppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: 'Choose your ride',
      ),
      body: Stack(
        children: [
          // Map Background Placeholder
          Container(color: const Color(0xFFF0F0F0)),
          
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32),
                  topRight: Radius.circular(32),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  RideOptionCard(
                    title: 'Ngatta Car',
                    price: '2.500 CFA',
                    eta: '4 min away',
                    arrival: '18:45 arrival',
                    icon: Icons.directions_car,
                    isSelected: selectedType == 'car',
                    onTap: () => setState(() => selectedType = 'car'),
                  ),
                  
                  RideOptionCard(
                    title: 'Ngatta Moto',
                    price: '1.200 CFA',
                    eta: '2 min away',
                    arrival: '18:38 arrival',
                    icon: Icons.motorcycle,
                    isSelected: selectedType == 'moto',
                    onTap: () => setState(() => selectedType = 'moto'),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Payment Method Selector
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.account_balance_wallet, color: AppColors.primaryTeal),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            'Mobile Money',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text('Change', style: TextStyle(color: AppColors.accentBlue)),
                        ),
                        const Icon(Icons.chevron_right, size: 16, color: AppColors.accentBlue),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 24),
                  
                  // Confirm Button
                  NgattaButton.primary(
                    text: selectedType == 'car' ? 'Confirm Ngatta Car Ride' : 'Confirm Ngatta Moto Ride',
                    onPressed: () => context.push('/searching'),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
