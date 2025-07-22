class HealthInsuranceProvider {
  final String id;
  final String name;

  HealthInsuranceProvider({required this.id, required this.name});

  // By overriding == and hashCode, we can compare two instances of this class.
  // This is crucial for the DropdownButton to find the selected item.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is HealthInsuranceProvider &&
        other.id == id &&
        other.name == name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}
