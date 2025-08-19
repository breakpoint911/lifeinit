import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';
import '../../domain/entities/shared_category.dart';

abstract class SharedDataRemoteDataSource {
  Stream<List<SharedCategory>> getSharedDataFrom({
    required String memberId,
    required String currentUserId,
  });
}

class SharedDataRemoteDataSourceImpl implements SharedDataRemoteDataSource {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  SharedDataRemoteDataSourceImpl({required this.firestore, required this.auth});

  @override
  Stream<List<SharedCategory>> getSharedDataFrom({
    required String memberId,
    required String currentUserId,
  }) {
    return firestore.collection('users').doc(memberId).snapshots().switchMap((
      memberDoc,
    ) {
      if (!memberDoc.exists) return Stream.value([]);

      final permissions =
          memberDoc.data()?['sharingPermissions'] as Map<String, dynamic>?;
      final sharedCategoryKeys = permissions?[currentUserId] as List<dynamic>?;

      if (sharedCategoryKeys == null || sharedCategoryKeys.isEmpty) {
        return Stream.value([]);
      }

      final memberName = memberDoc.data()?['name'] ?? 'A member';
      final List<Stream<SharedCategory>> categoryStreams = [];

      for (var categoryKey in sharedCategoryKeys) {
        final categoryDetails = _getCategoryDetails(categoryKey.toString());
        if (categoryDetails != null) {
          categoryStreams.add(
            firestore
                .collection('users')
                .doc(memberId)
                .collection(categoryDetails['collectionName']!)
                .snapshots()
                .map(
                  (snapshot) => SharedCategory(
                    name: categoryDetails['displayName']!,
                    items:
                        snapshot.docs
                            .map(
                              (doc) => _mapDocumentToSharedItem(
                                doc,
                                categoryDetails,
                                memberName,
                              ),
                            )
                            .toList(),
                  ),
                ),
          );
        }
      }

      if (categoryStreams.isEmpty) return Stream.value([]);

      return Rx.combineLatestList(categoryStreams);
    });
  }

  SharedItem _mapDocumentToSharedItem(
    DocumentSnapshot doc,
    Map<String, String> categoryDetails,
    String memberName,
  ) {
    final data = doc.data() as Map<String, dynamic>;
    final List<SharedDoc> documents = [];

    if (categoryDetails['collectionName'] == 'vehicles') {
      if (data['rcDocumentUrl'] != null)
        documents.add(SharedDoc(name: 'RC', url: data['rcDocumentUrl']));
      if (data['insuranceDocumentUrl'] != null)
        documents.add(
          SharedDoc(name: 'Insurance', url: data['insuranceDocumentUrl']),
        );
      if (data['pucDocumentUrl'] != null)
        documents.add(SharedDoc(name: 'PUC', url: data['pucDocumentUrl']));
    } else {
      if (data['documentUrl'] != null) {
        documents.add(SharedDoc(name: 'Document', url: data['documentUrl']));
      }
    }

    return SharedItem(
      title: data[categoryDetails['titleField']!] ?? 'N/A',
      subtitle: data[categoryDetails['subtitleField']!] ?? '',
      sharedBy: memberName,
      documents: documents,
    );
  }

  Map<String, String>? _getCategoryDetails(String categoryKey) {
    const details = {
      'health_insurance': {
        'collectionName': 'health_policies',
        'titleField': 'providerName',
        'subtitleField': 'policyNumber',
        'displayName': 'Health Insurance',
      },
      'life_insurance': {
        'collectionName': 'life_insurance_policies',
        'titleField': 'providerName',
        'subtitleField': 'policyNumber',
        'displayName': 'Life Insurance',
      },
      'vehicle_docs': {
        'collectionName': 'vehicles',
        'titleField': 'vehicleName',
        'subtitleField': 'registrationNumber',
        'displayName': 'Vehicle Docs',
      },
      'personal_ids': {
        'collectionName': 'personal_ids',
        'titleField': 'idType',
        'subtitleField': 'idNumber',
        'displayName': 'Personal IDs',
      },
      'medical_records': {
        'collectionName': 'medical_records',
        'titleField': 'recordName',
        'subtitleField': 'recordType',
        'displayName': 'Medical Records',
      },
      'property': {
        'collectionName': 'properties',
        'titleField': 'propertyNickname',
        'subtitleField': 'address',
        'displayName': 'Property',
      },
      'land': {
        'collectionName': 'lands',
        'titleField': 'landNickname',
        'subtitleField': 'surveyNumber',
        'displayName': 'Land',
      },
      'debts': {
        'collectionName': 'debts',
        'titleField': 'nickname',
        'subtitleField': 'lenderName',
        'displayName': 'Debts',
      },
      'important_notes': {
        'collectionName': 'important_notes',
        'titleField': 'title',
        'subtitleField': 'content',
        'displayName': 'Important Notes',
      },
    };
    return details[categoryKey];
  }
}
