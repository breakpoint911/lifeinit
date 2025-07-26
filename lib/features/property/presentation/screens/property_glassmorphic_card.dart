import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/property.dart';

class PropertyGlassmorphicCard extends StatelessWidget {
  final Property property;
  const PropertyGlassmorphicCard({Key? key, required this.property})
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
                property.propertyNickname,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Chip(
                label: Text(property.propertyType),
                backgroundColor: Colors.white.withOpacity(0.8),
              ),
              const SizedBox(height: 8),
              Text(
                property.address,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const Divider(color: Colors.white54, height: 20),
              Text(
                "Documents",
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildDocIcon('Sale Deed', property.saleDeedUrl),
                  _buildDocIcon('Tax Receipt', property.propertyTaxReceiptUrl),
                  _buildDocIcon('Insurance', property.homeInsuranceUrl),
                ],
              ),
              if (_hasUtilities()) ...[
                const Divider(color: Colors.white54, height: 20),
                Text(
                  "Utilities",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                if (property.electricityProvider != null &&
                    property.electricityProvider!.isNotEmpty)
                  _buildUtilityRow(
                    "Electricity",
                    "${property.electricityProvider}: ${property.electricityConsumerNumber}",
                  ),
                if (property.waterProvider != null &&
                    property.waterProvider!.isNotEmpty)
                  _buildUtilityRow(
                    "Water",
                    "${property.waterProvider}: ${property.waterConnectionId}",
                  ),
                if (property.gasProvider != null &&
                    property.gasProvider!.isNotEmpty)
                  _buildUtilityRow(
                    "Gas",
                    "${property.gasProvider}: ${property.gasConsumerId}",
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  bool _hasUtilities() {
    return (property.electricityProvider != null &&
            property.electricityProvider!.isNotEmpty) ||
        (property.waterProvider != null &&
            property.waterProvider!.isNotEmpty) ||
        (property.gasProvider != null && property.gasProvider!.isNotEmpty);
  }

  Widget _buildUtilityRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title: ",
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 14,
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocIcon(String title, String? url) {
    bool hasDoc = url != null;
    return Column(
      children: [
        IconButton(
          icon: Icon(
            Icons.description_outlined,
            color: hasDoc ? Colors.white : Colors.white38,
          ),
          onPressed:
              hasDoc
                  ? () async {
                    final uri = Uri.parse(url);
                    if (await canLaunchUrl(uri)) await launchUrl(uri);
                  }
                  : null,
        ),
        Text(
          title,
          style: TextStyle(
            color: hasDoc ? Colors.white : Colors.white38,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
