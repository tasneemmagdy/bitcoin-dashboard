List<double> movingAverage(List<double> data, int period) {
  List<double> ma = [];
  for (int i = 0; i < data.length; i++) {
    if (i < period - 1) {
      ma.add(0);
    } else {
      double sum = 0;
      for (int j = i - period + 1; j <= i; j++) sum += data[j];
      ma.add(sum / period);
    }
  }
  return ma;
}