import 'package:flutter/material.dart';
import 'package:personal_vault/features/debt/presentation/screens/widgets/debt_glassomorphic_card.dart';
import 'package:provider/provider.dart';
import '../../../profile/providers/user_profile_provider.dart';
import '../../../shared/presentation/widgets/deletable_card.dart';
import '../../../subscription/presentation/screens/upgrade_screen.dart';
import '../../domain/entities/debt.dart';
import '../../domain/repositories/debt_repository.dart';
import 'add_edit_debt_screen.dart';

class DebtListScreen extends StatelessWidget {
  final DebtRepository repository;
  const DebtListScreen({Key? key, required this.repository}) : super(key: key);

  void _handleAddDebt(BuildContext context, List<Debt> currentDebts) {
    final userProfileProvider = Provider.of<UserProfileProvider>(
      context,
      listen: false,
    );

    if (!userProfileProvider.isPro && currentDebts.length >= 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const UpgradeScreen()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => AddEditDebtScreen(repository: repository),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Debts & Liabilities'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4b6cb7), Color(0xFF182848)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<List<Debt>>(
          stream: repository.getDebts(),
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
              return const Center(
                child: Text(
                  'No debts found. Add one!',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              );
            }
            final debts = snapshot.data!;
            return ListView.builder(
              padding: const EdgeInsets.only(
                top: 120,
                left: 16,
                right: 16,
                bottom: 16,
              ),
              itemCount: debts.length,
              itemBuilder: (context, index) {
                final debt = debts[index];
                // Use the new reusable DeletableCard widget
                return DeletableCard(
                  itemKey: debt.id,
                  confirmationTitle: 'Delete Debt?',
                  onDelete: () => repository.deleteDebt(debt),
                  child: DebtGlassmorphicCard(debt: debt),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: StreamBuilder<List<Debt>>(
        stream: repository.getDebts(),
        builder: (context, snapshot) {
          return FloatingActionButton(
            onPressed: () => _handleAddDebt(context, snapshot.data ?? []),
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
