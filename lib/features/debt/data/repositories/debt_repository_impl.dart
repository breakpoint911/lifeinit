import 'dart:io';
import '../../../shared/services/deletion_service.dart';
import '../../domain/entities/debt.dart';
import '../../domain/repositories/debt_repository.dart';
import '../datasources/debt_remote_datasource.dart';
import '../models/debt_model.dart';

class DebtRepositoryImpl implements DebtRepository {
  final DebtRemoteDataSource remoteDataSource;
  final DeletionService deletionService; // Add the service as a dependency

  DebtRepositoryImpl({
    required this.remoteDataSource,
    required this.deletionService, // Require it in the constructor
  });

  @override
  Stream<List<Debt>> getDebts() => remoteDataSource.getDebts();

  @override
  Future<void> addDebt(Debt debt, {File? documentFile}) {
    final model = DebtModel(
      id: debt.id,
      nickname: debt.nickname,
      debtType: debt.debtType,
      lenderName: debt.lenderName,
      accountNumber: debt.accountNumber,
      outstandingAmount: debt.outstandingAmount,
      emiAmount: debt.emiAmount,
      dueDate: debt.dueDate,
      documentUrl: debt.documentUrl,
    );
    return remoteDataSource.addDebt(model, documentFile: documentFile);
  }

  @override
  Future<void> deleteDebt(Debt debt) {
    // Use the generic service to perform the deletion
    return deletionService.deleteItem(
      collectionName: 'debts',
      documentId: debt.id,
      fileUrls: [debt.documentUrl],
    );
  }
}
