import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class CollectionAutoDebit extends StatelessWidget {
  final bool isAutoDebit;
  final Function(bool) onChanged;

  const CollectionAutoDebit({super.key, required this.isAutoDebit, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(36, 16, 36, 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    '매월 25일',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -.5,
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    '용돈 자동 이체',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -.5,
                    ),
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      value: isAutoDebit,
                      onChanged: onChanged,
                      activeThumbColor: AppColors.mint,
                      inactiveThumbColor: AppColors.grayMedium,
                      inactiveTrackColor: AppColors.graySoft,
                    ),
                  ),
                ],
              ),
              const Text(
                '10,000원',
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  letterSpacing: -.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
