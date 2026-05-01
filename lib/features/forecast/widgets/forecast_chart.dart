import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ForecastChart extends StatelessWidget {
  final List<FlSpot> actual;
  final List<FlSpot> forecast;
  final List<FlSpot>? lowerBand;
  final List<FlSpot>? upperBand;

  const ForecastChart({
    super.key,
    required this.actual,
    required this.forecast,
    this.lowerBand,
    this.upperBand,
  });

  @override
  Widget build(BuildContext context) {
    List<LineChartBarData> lines = [
      LineChartBarData(
        spots: actual,
        isCurved: true,
        color: Colors.black,
        barWidth: 2,
        dotData: FlDotData(show: false),
      ),
      LineChartBarData(
        spots: forecast,
        isCurved: true,
        color: Colors.blue,
        barWidth: 2,
        dotData: FlDotData(show: false),
      ),
    ];

    if (lowerBand != null && upperBand != null) {
      lines.add(LineChartBarData(
        spots: lowerBand!,
        isCurved: true,
        color: Colors.blue.withOpacity(0.2),
        barWidth: 0,
        dotData: FlDotData(show: false),
        belowBarData: BarAreaData(
          show: true,
          color: Colors.blue.withOpacity(0.2),
        ),
      ));
      lines.add(LineChartBarData(
        spots: upperBand!,
        isCurved: true,
        color: Colors.blue.withOpacity(0.2),
        barWidth: 0,
        dotData: FlDotData(show: false),
        belowBarData: BarAreaData(show: false),
      ));
    }

    return LineChart(
      LineChartData(
        lineBarsData: lines,
        gridData: FlGridData(show: true),
        titlesData: FlTitlesData(show: true),
        borderData: FlBorderData(show: false),
      ),
    );
  }
}