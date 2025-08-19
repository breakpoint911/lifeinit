import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../shared_data/domain/entities/shared_category.dart';
import '../../../shared_data/domain/repositories/shared_data_repository.dart';
import '../../../shared_data/data/repositories/shared_data_repository_impl.dart';
import '../../../shared_data/data/datasources/shared_data_remote_datasource.dart';
import '../../../shared_data/presentation/shared_item_card.dart';
import '../../domain/entities/family_member.dart';

class ViewSharedScreen extends StatefulWidget {
  final FamilyMember member;
  const ViewSharedScreen({Key? key, required this.member}) : super(key: key);

  @override
  _ViewSharedScreenState createState() => _ViewSharedScreenState();
}

class _ViewSharedScreenState extends State<ViewSharedScreen> {
  late final SharedDataRepository _repository;
  late Stream<List<SharedCategory>> _sharedDataStream;
  final String? _currentUserId = FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    _repository = SharedDataRepositoryImpl(
      remoteDataSource: SharedDataRemoteDataSourceImpl(
        firestore: FirebaseFirestore.instance,
        auth: FirebaseAuth.instance,
      ),
    );

    if (_currentUserId != null) {
      _sharedDataStream = _repository.getSharedDataFrom(
        memberId: widget.member.uid,
        currentUserId: _currentUserId!,
      );
    } else {
      _sharedDataStream = Stream.value([]);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUserId == null) {
      return const Scaffold(
        body: Center(child: Text("Error: You are not logged in.")),
      );
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "${widget.member.name}'s Shared Vault",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF434343),
              Color(0xFF000000),
            ], // Neutral dark gradient
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: StreamBuilder<List<SharedCategory>>(
            stream: _sharedDataStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text(
                    'Error: ${snapshot.error}',
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      '${widget.member.name} has not shared anything with you yet.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                );
              }
              final categories = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final category = categories[index];
                  if (category.items.isEmpty) return const SizedBox.shrink();
                  return GlassmorphicExpansionCard(category: category);
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

// New Widget for Glassmorphic Expansion Tile
class GlassmorphicExpansionCard extends StatelessWidget {
  final SharedCategory category;
  const GlassmorphicExpansionCard({Key? key, required this.category})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: ExpansionTile(
            title: Text(
              category.name,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            iconColor: Colors.white,
            collapsedIconColor: Colors.white,
            children:
                category.items.map((item) {
                  return Container(
                    color: Colors.black.withOpacity(0.1),
                    child: SharedItemCard(item: item),
                  );
                }).toList(),
          ),
        ),
      ),
    );
  }
}
