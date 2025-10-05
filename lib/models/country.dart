class Country {
  final String name;
  final String code;
  final String currencyCode;
  final String currencyName;
  final String flag;

  const Country({
    required this.name,
    required this.code,
    required this.currencyCode,
    required this.currencyName,
    required this.flag,
  });

  @override
  String toString() => name;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Country &&
          runtimeType == other.runtimeType &&
          code == other.code;

  @override
  int get hashCode => code.hashCode;
}
