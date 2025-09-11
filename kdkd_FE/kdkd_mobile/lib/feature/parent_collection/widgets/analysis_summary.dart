import 'package:flutter/material.dart';

class AnalysisSummary extends StatelessWidget {
  const AnalysisSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(38, 128, 128, 128),
            spreadRadius: 2,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(
            Icons.lightbulb_outline,
            color: Colors.blueAccent,
            size: 28,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              '지난 주에 비해 쇼핑 지출이 15% 늘었어요. 현명한 소비 습관을 길러봐요!',
              style: TextStyle(fontSize: 14, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }
}