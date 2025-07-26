import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../../domain/entities/medical_report.dart';

class MedicalRecordGlassmorphicCard extends StatelessWidget {
  final MedicalRecord record;
  const MedicalRecordGlassmorphicCard({Key? key, required this.record})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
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
              Text(
                record.recordName,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Chip(
                label: Text(record.recordType),
                backgroundColor: Colors.white.withOpacity(0.8),
                padding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              const SizedBox(height: 8),
              Text(
                'Date: ${dateFormat.format(record.recordDate)}',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 16,
                ),
              ),
              if (record.notes != null && record.notes!.isNotEmpty) ...[
                const Divider(color: Colors.white54, height: 20),
                Text(
                  record.notes!,
                  style: TextStyle(color: Colors.white.withOpacity(0.9)),
                ),
              ],
              if (record.documentUrl != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.visibility_outlined,
                        color: Colors.white,
                      ),
                      tooltip: 'View Document',
                      onPressed: () async {
                        final url = Uri.parse(record.documentUrl!);
                        if (await canLaunchUrl(url)) await launchUrl(url);
                      },
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.share_outlined,
                        color: Colors.white,
                      ),
                      tooltip: 'Share Document',
                      onPressed: () {
                        Share.share(
                          'Here is my medical document: ${record.documentUrl}',
                        );
                      },
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
