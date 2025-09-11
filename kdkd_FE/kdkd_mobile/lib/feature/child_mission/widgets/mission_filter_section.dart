import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class MissionFilterSection extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onSelect;

  const MissionFilterSection({super.key, required this.selectedIndex, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            _buildFilterButton(0, '진행중인 미션'),
            const SizedBox(width: 8),
            _buildFilterButton(1, '완료된 미션'),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterButton(int index, String text) {
    bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onSelect(index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: AppFonts.labelMedium.copyWith(
            color: isSelected ? Colors.white : AppColors.grayMedium,
          ),
        ),
      ),
    );
  }
}
