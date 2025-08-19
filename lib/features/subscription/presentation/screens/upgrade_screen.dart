import 'package:flutter/material.dart';
import 'dart:ui';
import '../../domain/entities/subscription_product.dart';
import '../../repositories/subscription_repository.dart';
import '../../repositories/subscription_repository_impl.dart';
import '../../services/subscription_service.dart';

class UpgradeScreen extends StatefulWidget {
  const UpgradeScreen({Key? key}) : super(key: key);

  @override
  _UpgradeScreenState createState() => _UpgradeScreenState();
}

class _UpgradeScreenState extends State<UpgradeScreen> {
  late final SubscriptionRepository _repository;
  late Future<List<SubscriptionProduct>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _repository = SubscriptionRepositoryImpl(SubscriptionService());
    _repository.initialize();
    _productsFuture = _repository.getAvailableSubscriptions();

    // Listen for successful purchases to update the user's tier
    _repository.purchaseStream.listen((isSuccess) {
      if (isSuccess && mounted) {
        // Here you would call a function to update the user's tier in Firestore
        // e.g., widget.profileRepository.updateUserTier('pro');
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Purchase Successful! Welcome to Pro.')),
        );
        Navigator.of(context).pop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(),
                const Text(
                  'Go PRO',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Unlock all features and secure your entire life vault.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 48),
                _buildFeatureRow(
                  Icons.check_circle_outline,
                  'Unlimited Documents',
                ),
                _buildFeatureRow(
                  Icons.family_restroom_outlined,
                  'Invite up to 5 Family Members',
                ),
                _buildFeatureRow(
                  Icons.cloud_upload_outlined,
                  '10 GB of Secure Storage',
                ),
                _buildFeatureRow(
                  Icons.admin_panel_settings_outlined,
                  'Access to Nominee Feature (Coming Soon)',
                ),
                const Spacer(),
                FutureBuilder<List<SubscriptionProduct>>(
                  future: _productsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Text(
                        "No products found",
                        style: TextStyle(color: Colors.white),
                      );
                    }
                    // For simplicity, we'll just use the first product found.
                    // A real app would let the user choose between monthly/yearly.
                    final product = snapshot.data!.first;
                    return ElevatedButton(
                      onPressed: () {
                        _repository.purchaseSubscription(product);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF667EEA),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Upgrade Now - ${product.price}/year',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
