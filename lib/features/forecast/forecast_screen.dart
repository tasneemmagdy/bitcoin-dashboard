import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'widgets/forecast_chart.dart';
import '../dashboard/widgets/kpi_card.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<FlSpot> actualSpots = [
      FlSpot(0, 30000),
      FlSpot(1, 31000),
      FlSpot(2, 32000),
    ];
    List<FlSpot> forecastSpots = [
      FlSpot(0, 30500),
      FlSpot(1, 31200),
      FlSpot(2, 32500),
    ];
    List<FlSpot> lowerSpots = [
      FlSpot(0, 30000),
      FlSpot(1, 30800),
      FlSpot(2, 31800),
    ];
    List<FlSpot> upperSpots = [
      FlSpot(0, 31000),
      FlSpot(1, 31600),
      FlSpot(2, 33200),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Forecast")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ForecastChart(
                actual: actualSpots,
                forecast: forecastSpots,
                lowerBand: lowerSpots,
                upperBand: upperSpots,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                KpiCard(title: "MAE", value: "500"),
                KpiCard(title: "RMSE", value: "700"),
                KpiCard(title: "MAPE", value: "1.6%"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}