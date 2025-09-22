import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:kdkd_mobile/feature/parent_collection/models/spending_item.dart';

class SpendingBarChart extends StatelessWidget {
  final Color thisMonthColor;
  final Color lastMonthColor;
  final List<SpendingItem> thisData;
  final List<SpendingItem> lastData;

  const SpendingBarChart({
    super.key,
    required this.thisMonthColor,
    required this.lastMonthColor,
    required this.thisData,
    required this.lastData,
  });

  @override
  Widget build(BuildContext context) {
    // 카테고리별로 데이터 그룹화
    final Map<String, double> thisMonthByCategory = {};
    final Map<String, double> lastMonthByCategory = {};

    for (final item in thisData) {
      thisMonthByCategory[item.category] = (thisMonthByCategory[item.category] ?? 0) + item.amount;
    }

    for (final item in lastData) {
      lastMonthByCategory[item.category] = (lastMonthByCategory[item.category] ?? 0) + item.amount;
    }

    // 모든 카테고리 수집
    final categories = <String>{...thisMonthByCategory.keys, ...lastMonthByCategory.keys}.toList();
    categories.sort();

    final List<BarChartGroupData> barGroups = List.generate(categories.length, (index) {
      final category = categories[index];
      final thisMonthValue = (thisMonthByCategory[category] ?? 0) / 1000; // 천원 단위로 변환
      final lastMonthValue = (lastMonthByCategory[category] ?? 0) / 1000;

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
