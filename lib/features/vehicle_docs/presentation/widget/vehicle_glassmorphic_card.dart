import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/vehicle.dart';

class VehicleGlassmorphicCard extends StatelessWidget {
  final Vehicle vehicle;
  const VehicleGlassmorphicCard({Key? key, required this.vehicle})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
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
              Text(
                vehicle.vehicleName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                vehicle.registrationNumber,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const Divider(color: Colors.white54, height: 30),
              _buildDocRow('RC', vehicle.rcExpiryDate, vehicle.rcDocumentUrl),
              const SizedBox(height: 12),
              _buildDocRow(
                'Insurance',
                vehicle.insuranceExpiryDate,
                vehicle.insuranceDocumentUrl,
              ),
              const SizedBox(height: 12),
              _buildDocRow(
                'Emission (PUC)',
                vehicle.pucExpiryDate,
                vehicle.pucDocumentUrl,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocRow(String title, DateTime? expiryDate, String? docUrl) {
    final dateFormat = DateFormat('dd MMM yyyy');
    final isExpired = expiryDate != null && expiryDate.isBefore(DateTime.now());

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                expiryDate != null
                    ? 'Expires: ${dateFormat.format(expiryDate)}'
                    : 'Not set',
                style: TextStyle(
                  color: isExpired ? Colors.redAccent[100] : Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        if (docUrl != null)
          IconButton(
            icon: const Icon(Icons.visibility, color: Colors.white),
            onPressed: () async {
              final url = Uri.parse(docUrl);
              if (await canLaunchUrl(url)) await launchUrl(url);
            },
          ),
      ],
    );
  }
}
