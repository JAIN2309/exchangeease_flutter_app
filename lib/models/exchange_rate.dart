class ExchangeRate {
  final String baseCurrency;
  final String targetCurrency;
  final double rate;
  final DateTime lastUpdated;

  const ExchangeRate({
    required this.baseCurrency,
    required this.targetCurrency,
    required this.rate,
    required this.lastUpdated,
  });

  factory ExchangeRate.fromJson(Map<String, dynamic> json, String base, String target) {
    return ExchangeRate(
      baseCurrency: base,
      targetCurrency: target,
      rate: (json['rates'][target] as num).toDouble(),
      lastUpdated: DateTime.now(),
    );
  }

  double convert(double amount) {
    return amount * rate;
  }
}
