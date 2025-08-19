class Debt {
  final String id;
  final String nickname;
  final String debtType; // e.g., 'Home Loan', 'Credit Card'
  final String lenderName;
  final String accountNumber;
  final double outstandingAmount;
  final double emiAmount;
  final int dueDate; // Day of the month
  final String? documentUrl;

  Debt({
    required this.id,
    required this.nickname,
    required this.debtType,
    required this.lenderName,
    required this.accountNumber,
    required this.outstandingAmount,
    required this.emiAmount,
    required this.dueDate,
    this.documentUrl,
  });
}
