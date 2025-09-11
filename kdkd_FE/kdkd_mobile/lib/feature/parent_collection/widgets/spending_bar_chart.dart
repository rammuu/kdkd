import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class SpendingBarChart extends StatelessWidget {
  final Color thisMonthColor;
  final Color lastMonthColor;
  final Map<String, List<double>> spendingData;
  final List<String> categories;

  const SpendingBarChart({
    super.key,
    required this.thisMonthColor,
    required this.lastMonthColor,
    required this.spendingData,
    required this.categories,
  });

  @override
  Widget build(BuildContext context) {
    // Creating bar groups from the sample data
    final List<BarChartGroupData> barGroups = List.generate(categories.length, (index) {
      final thisMonthValue = spendingData['thisMonth']![index];
      final lastMonthValue = spendingData['lastMonth']![index];

      return BarChartGroupData(
        x: index,
        barRods: [
          // Bar for this month
          BarChartRodData(
            toY: thisMonthValue,
            color: thisMonthColor,
            width: 8,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
          ),
          // Bar for last month
          BarChartRodData(
            toY: lastMonthValue,
            color: lastMonthColor,
            width: 8,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(4),
              topRight: Radius.circular(4),
            ),
          ),
        ],
        barsSpace: 4, // Space between the two bars within a group
      );
    });

    // Configuration for the BarChart
    final BarChartData barChartData = BarChartData(
      barGroups: barGroups,
      alignment: BarChartAlignment.spaceAround,
      maxY: 130, // Increased max Y value to accommodate all data
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            getTitlesWidget: (double value, TitleMeta meta) {
              final index = value.toInt();
              if (index >= 0 && index < categories.length) {
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    categories[index],
                    style: const TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                );
              }
              return const SizedBox.shrink();
            },
            reservedSize: 38,
          ),
        ),
        leftTitles: AxisTitles(),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      borderData: FlBorderData(show: false),
      gridData: const FlGridData(show: false),

      barTouchData: BarTouchData(
        enabled: true,
        touchTooltipData: BarTouchTooltipData(
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            String month = rodIndex == 0 ? '이번 달' : '지난 달';
            return BarTooltipItem(
              '${categories[group.x]}\n',
              const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              children: <TextSpan>[
                TextSpan(
                  text: '$month: ${(rod.toY * 1000).toStringAsFixed(0)}원',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );

    return SizedBox(
      height: 300,
      child: BarChart(barChartData),
    );
  }
}
