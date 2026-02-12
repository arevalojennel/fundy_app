import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class MonthlyTripleLineGraph extends StatelessWidget {
  final List<Map<String, dynamic>> data;
  final double height;
  final int maxPoints;

  const MonthlyTripleLineGraph({
    super.key,
    required this.data,
    this.height = 240,
    this.maxPoints = 6,
  });

  @override
  Widget build(BuildContext context) {
    // Take last maxPoints months if more, else all
    final values = data.length > maxPoints
        ? data.sublist(data.length - maxPoints)
        : List<Map<String, dynamic>>.from(data).reversed.toList();

    // Extract datasets
    final savingsData = values
        .map((e) =>
            e['savings'] != null ? (e['savings'] as num).toDouble() : null)
        .toList();
    final expensesData = values
        .map((e) =>
            e['expenses'] != null ? (e['expenses'] as num).toDouble() : null)
        .toList();
    final balanceData = values
        .map((e) =>
            e['balance'] != null ? (e['balance'] as num).toDouble() : null)
        .toList();

    // Convert all datasets to FlSpots with nulls as FlSpot.nullSpot
    final savingsSpots = _spotsWithNulls(savingsData);
    final expensesSpots = _spotsWithNulls(expensesData);
    final balanceSpots = _spotsWithNulls(balanceData);

    // Calculate minY and maxY dynamically, ignoring nulls
    final allYValues = [
      ...savingsData.where((e) => e != null).map((e) => e!),
      ...expensesData.where((e) => e != null).map((e) => e!),
      ...balanceData.where((e) => e != null).map((e) => e!),
    ];
    final double maxY = allYValues.isEmpty
        ? 1
        : allYValues.reduce((a, b) => a > b ? a : b) * 1.2;
    final double minY = allYValues.isEmpty
        ? 0
        : allYValues.reduce((a, b) => a < b ? a : b) * 1.2;

    return SizedBox(
      height: height,
      width: double.infinity,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: (maxPoints - 1).toDouble(),
          minY: minY > 0 ? 0 : minY,
          maxY: maxY < 0 ? 0 : maxY,
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval: (maxY - minY) / 4,
          ),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(
            topTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles:
                const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 50,
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                interval: 1,
                getTitlesWidget: (value, meta) {
                  final index = value.toInt();
                  if (index < 0 || index >= values.length) {
                    return const SizedBox.shrink();
                  }
                  final monthName = values[index]['monthName'];
                  if (monthName == null) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      monthName,
                      style: const TextStyle(fontSize: 10),
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            _line(savingsSpots, const Color(0xFF27AE60)),
            _line(expensesSpots, const Color(0xFFE74C3C)),
            _line(balanceSpots, const Color(0xFF3498DB)),
          ],
        ),
      ),
    );
  }

  /// Convert list of numbers to FlSpots; null values become FlSpot.nullSpot
  List<FlSpot> _spotsWithNulls(List<double?> data) {
    return List.generate(
      data.length,
      (i) => data[i] != null ? FlSpot(i.toDouble(), data[i]!) : FlSpot.nullSpot,
    );
  }

  LineChartBarData _line(List<FlSpot> spots, Color color) {
    return LineChartBarData(
      spots: spots,
      isCurved: false,
      barWidth: 3,
      color: color,
      dotData: const FlDotData(show: true),
      belowBarData: BarAreaData(
        show: true,
        gradient: LinearGradient(colors: [
          color.withOpacity(0.3),
          color.withOpacity(0.0),
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter),
      ),
    );
  }
}
