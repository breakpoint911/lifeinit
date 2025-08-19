import 'dart:io';

import '../entities/debt.dart';

abstract class DebtRepository {
  Stream<List<Debt>> getDebts();
  Future<void> addDebt(Debt debt, {File? documentFile});
  Future<void> deleteDebt(Debt debt);
}
