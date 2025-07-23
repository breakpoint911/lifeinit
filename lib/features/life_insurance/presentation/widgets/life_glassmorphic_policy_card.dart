import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/life_insurance_policy.dart';

class LifeGlassmorphicPolicyCard extends StatelessWidget {
  final LifeInsurancePolicy policy;

  const LifeGlassmorphicPolicyCard({Key? key, required this.policy})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final currencyFormat = NumberFormat.currency(locale: 'en_IN', symbol: '₹');
    final dateFormat = DateFormat('dd MMM yyyy');

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.2),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      policy.providerName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (policy.documentUrl != null)
                    IconButton(
                      icon: const Icon(
                        Icons.picture_as_pdf_outlined,
                        color: Colors.white,
                      ),
                      onPressed: () async {
                        final url = Uri.parse(policy.documentUrl!);
                        if (await canLaunchUrl(url)) await launchUrl(url);
                      },
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Chip(
                label: Text(policy.policyType),
                backgroundColor: Colors.white.withOpacity(0.8),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              const SizedBox(height: 8),
              Text(
                'Policy No: ${policy.policyNumber}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const Divider(color: Colors.white54, height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildInfoColumn(
                    'Sum Assured',
                    currencyFormat.format(policy.sumAssured),
                  ),
                  _buildInfoColumn('Nominee', policy.nominee),
                  _buildInfoColumn(
                    'Expires On',
                    dateFormat.format(policy.expiryDate),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoColumn(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
