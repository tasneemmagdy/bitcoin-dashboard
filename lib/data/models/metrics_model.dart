class MetricsModel {
  final double mae;
  final double rmse;
  final double mape;

  MetricsModel({
    required this.mae,
    required this.rmse,
    required this.mape,
  });

  factory MetricsModel.fromJson(Map<String, dynamic> json) {
    return MetricsModel(
      mae: double.parse(json['MAE'].toString()),
      rmse: double.parse(json['RMSE'].toString()),
      mape: double.parse(json['MAPE'].toString()),
    );
  }
}