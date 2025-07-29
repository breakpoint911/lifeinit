import 'package:flutter/material.dart';

class ExpiringItem {
  final String title;
  final String subtitle;
  final DateTime expiryDate;
  final IconData icon;
  final String category;

  ExpiringItem({
    required this.title,
    required this.subtitle,
    required this.expiryDate,
    required this.icon,
    required this.category,
  });

  int get daysLeft {
    return expiryDate.difference(DateTime.now()).inDays;
  }
}
