import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:url_launcher/url_launcher.dart';
import '../../domain/entities/land.dart';

class LandGlassmorphicCard extends StatelessWidget {
  final Land land;
  const LandGlassmorphicCard({Key? key, required this.land}) : super(key: key);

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
                land.landNickname,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Chip(
                label: Text(land.zoningType),
                backgroundColor: Colors.white.withOpacity(0.8),
              ),
              const SizedBox(height: 8),
              Text(
                'Survey No: ${land.surveyNumber}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Area: ${land.totalArea} ${land.areaUnit}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                land.location,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              const Divider(color: Colors.white54, height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildDocIcon('Sale Deed', land.saleDeedUrl),
                  _buildDocIcon('Tax Receipt', land.landTaxReceiptUrl),
                  _buildDocIcon('Survey Sketch', land.surveySketchUrl),
                  _buildDocIcon('EC', land.ecUrl),
                ],
              ),
            ],
          ),
        ),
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
