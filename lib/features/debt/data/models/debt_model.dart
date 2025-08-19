import '../../domain/entities/debt.dart';

class DebtModel extends Debt {
  DebtModel({
    required String id,
    required String nickname,
    required String debtType,
    required String lenderName,
    required String accountNumber,
    required double outstandingAmount,
    required double emiAmount,
    required int dueDate,
    String? documentUrl,
  }) : super(
         id: id,
         nickname: nickname,
         debtType: debtType,
         lenderName: lenderName,
         accountNumber: accountNumber,
         outstandingAmount: outstandingAmount,
         emiAmount: emiAmount,
         dueDate: dueDate,
         documentUrl: documentUrl,
       );

  factory DebtModel.fromMap(String id, Map<String, dynamic> map) {
    return DebtModel(
      id: id,
      nickname: map['nickname'],
      debtType: map['debtType'],
      lenderName: map['lenderName'],
      accountNumber: map['accountNumber'],
      outstandingAmount: (map['outstandingAmount'] as num).toDouble(),
      emiAmount: (map['emiAmount'] as num).toDouble(),
      dueDate: map['dueDate'],
      documentUrl: map['documentUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nickname': nickname,
      'debtType': debtType,
      'lenderName': lenderName,
      'accountNumber': accountNumber,
      'outstandingAmount': outstandingAmount,
      'emiAmount': emiAmount,
      'dueDate': dueDate,
      'documentUrl': documentUrl,
    };
  }

  DebtModel copyWith({String? documentUrl}) {
    return DebtModel(
      id: id,
      nickname: nickname,
      debtType: debtType,
      lenderName: lenderName,
      accountNumber: accountNumber,
      outstandingAmount: outstandingAmount,
      emiAmount: emiAmount,
      dueDate: dueDate,
      documentUrl: documentUrl ?? this.documentUrl,
    );
  }
}
