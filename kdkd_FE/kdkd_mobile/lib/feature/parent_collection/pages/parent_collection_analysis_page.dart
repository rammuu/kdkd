import 'package:flutter/material.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_collection/models/spending_item.dart'; // New import
import 'package:kdkd_mobile/feature/parent_collection/widgets/analysis_summary.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/chart_legend.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/spending_bar_chart.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/spending_list_item.dart'; // New import

class ParentCollectionAnalysisPage extends StatelessWidget {
  const ParentCollectionAnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Define colors for the two bars
    const Color thisMonthColor = AppColors.primary;
    const Color lastMonthColor = AppColors.violet;

    // Data for the bar chart
    final Map<String, List<double>> spendingData = {
      'thisMonth': [50, 80, 120, 70, 100, 60, 90],
      'lastMonth': [45, 75, 110, 80, 95, 55, 85],
    };
    final List<String> categories = ['식비', '교통', '쇼핑', '여가', '교육', '의료', '기타'];

    // Sample data for spending list
    final List<SpendingItem> spendingList = [
      SpendingItem(category: '식비', description: '점심 식사', date: '2024.07.10', amount: 15000),
      SpendingItem(category: '교통', description: '버스 요금', date: '2024.07.09', amount: 1250),
      SpendingItem(category: '쇼핑', description: '온라인 쇼핑', date: '2024.07.08', amount: 50000),
      SpendingItem(category: '여가', description: '영화 관람', date: '2024.07.07', amount: 14000),
      SpendingItem(category: '교육', description: '학원비', date: '2024.07.06', amount: 100000),
      SpendingItem(category: '의료', description: '약국', date: '2024.07.05', amount: 5000),
      SpendingItem(category: '기타', description: '잡화 구매', date: '2024.07.04', amount: 8000),
    ];

    return Scaffold(
      appBar: CustomAppBar(
        useBackspace: true,
        title: "소비패턴 분석",
        actionType: AppBarActionType.none,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    '생활 필수형',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  // Legend for the bars
                  ChartLegend(
                    thisMonthColor: thisMonthColor,
                    lastMonthColor: lastMonthColor,
                  ),
                  const SizedBox(height: 24),
                  SpendingBarChart(
                    thisMonthColor: thisMonthColor,
                    lastMonthColor: lastMonthColor,
                    spendingData: spendingData, // Pass data
                    categories: categories, // Pass data
                  ),
                  const SizedBox(height: 30),
                  const AnalysisSummary(),
                  const SizedBox(height: 20),

                  // 소비 내역 리스트
                  const Text(
                    '소비 내역',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ListView.builder(
                    shrinkWrap: true, // Important for nested scrollables
                    physics: const NeverScrollableScrollPhysics(), // Disable scrolling for nested list
                    itemCount: spendingList.length,
                    itemBuilder: (context, index) {
                      final item = spendingList[index];
                      return SpendingListItem(
                        category: item.category,
                        description: item.description,
                        date: item.date,
                        amount: item.amount,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
