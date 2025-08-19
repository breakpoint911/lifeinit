class HealthInsuranceProvider {
  final String id;
  final String name;

  HealthInsuranceProvider({required this.id, required this.name});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HealthInsuranceProvider &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
