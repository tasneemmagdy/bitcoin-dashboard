class ForecastModel {
  final double actual;
  final double forecast;
  final double lower;
  final double upper;

  ForecastModel({
    required this.actual,
    required this.forecast,
    required this.lower,
    required this.upper,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      actual: (json['actual'] ?? 0).toDouble(),
      forecast: (json['forecast'] ?? 0).toDouble(),
      lower: (json['lower'] ?? 0).toDouble(),
      upper: (json['upper'] ?? 0).toDouble(),
    );
  }
}