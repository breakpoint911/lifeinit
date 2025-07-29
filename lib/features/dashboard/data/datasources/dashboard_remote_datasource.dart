import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/entities/expiring_item.dart';
import 'package:flutter/material.dart';

abstract class DashboardRemoteDataSource {
  Stream<List<ExpiringItem>> getUpcomingExpiries();
  Future<int> getTotalItemCount();
}

class DashboardRemoteDataSourceImpl implements DashboardRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  DashboardRemoteDataSourceImpl({required this.firestore, required this.auth});

  @override
  Stream<List<ExpiringItem>> getUpcomingExpiries() {
    final userId = auth.currentUser?.uid;
    if (userId == null) return Stream.value([]);

    final now = Timestamp.now();
    final thirtyDaysFromNow = Timestamp.fromDate(
      DateTime.now().add(const Duration(days: 30)),
    );

    Stream<List<ExpiringItem>> createStream(
      String collection,
      String dateField,
      String titleField,
      String category,
      IconData icon,
    ) {
      return firestore
          .collection('users')
          .doc(userId)
          .collection(collection)
          .where(dateField, isGreaterThanOrEqualTo: now)
          .where(dateField, isLessThanOrEqualTo: thirtyDaysFromNow)
          .snapshots()
          .map(
            (snapshot) =>
                snapshot.docs.map((doc) {
                  final data = doc.data();
                  return ExpiringItem(
                    title: data[titleField] ?? 'N/A',
                    subtitle: category,
                    expiryDate: (data[dateField] as Timestamp).toDate(),
                    icon: icon,
                    category: category,
                  );
                }).toList(),
          )
          .handleError((error) {
            print('Firestore Query Error for $collection: $error');
            return <ExpiringItem>[];
          });
    }

    final healthStream = createStream(
      'health_policies',
      'expiryDate',
      'providerName',
      'Health Insurance',
      Icons.favorite_border,
    );
    final lifeStream = createStream(
      'life_insurance_policies',
      'expiryDate',
      'providerName',
      'Life Insurance',
      Icons.shield_outlined,
    );
    final vehicleRcStream = createStream(
      'vehicles',
      'rcExpiryDate',
      'vehicleName',
      'Vehicle RC',
      Icons.directions_car_outlined,
    );
    final vehicleInsuranceStream = createStream(
      'vehicles',
      'insuranceExpiryDate',
      'vehicleName',
      'Vehicle Insurance',
      Icons.directions_car_outlined,
    );
    final vehiclePucStream = createStream(
      'vehicles',
      'pucExpiryDate',
      'vehicleName',
      'Vehicle PUC',
      Icons.directions_car_outlined,
    );

    final controller = StreamController<List<ExpiringItem>>();
    final subscriptions = <StreamSubscription>[];
    final allItems = <String, List<ExpiringItem>>{};

    void updateCombinedList() {
      final combined = allItems.values.expand((list) => list).toList();
      combined.sort((a, b) => a.expiryDate.compareTo(b.expiryDate));
      controller.add(combined);
    }

    void listenToStream(Stream<List<ExpiringItem>> stream, String key) {
      subscriptions.add(
        stream.listen((items) {
          allItems[key] = items;
          updateCombinedList();
        }),
      );
    }

    listenToStream(healthStream, 'health');
    listenToStream(lifeStream, 'life');
    listenToStream(vehicleRcStream, 'rc');
    listenToStream(vehicleInsuranceStream, 'insurance');
    listenToStream(vehiclePucStream, 'puc');

    controller.onCancel = () {
      for (var sub in subscriptions) {
        sub.cancel();
      }
    };

    return controller.stream;
  }

  @override
  Future<int> getTotalItemCount() async {
    final userId = auth.currentUser?.uid;
    if (userId == null) return 0;

    final collections = [
      'health_policies',
      'life_insurance_policies',
      'vehicles',
      'personal_ids',
      'medical_records',
      'properties',
      'lands',
      'emergency_contacts',
      'important_notes',
    ];

    int totalCount = 0;
    for (final collectionName in collections) {
      final snapshot =
          await firestore
              .collection('users')
              .doc(userId)
              .collection(collectionName)
              .count()
              .get();
      totalCount += snapshot.count ?? 0;
    }
    return totalCount;
  }
}
