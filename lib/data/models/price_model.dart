class PriceModel {
  final DateTime date;
  final double close;

  PriceModel({
    required this.date,
    required this.close,
  });

  factory PriceModel.fromJson(Map<String, dynamic> json) {
    return PriceModel(
      date: DateTime.parse(json['Date']),
      close: double.parse(json['Close'].toString()),
    );
  }
}