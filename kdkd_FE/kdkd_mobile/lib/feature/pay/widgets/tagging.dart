import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/pay/widgets/receive_tagging.dart';
import 'package:kdkd_mobile/feature/pay/widgets/send_tagging.dart';

class Tagging extends StatefulWidget {
  const Tagging({super.key});

  @override
  State<Tagging> createState() => _TaggingState();
}

class _TaggingState extends State<Tagging> {
  int _selectedIndex = 0; // 0: 보내기, 1: 받기

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/svgs/post.svg'),
                const SizedBox(height: 16),
                ToggleButtons(
                  borderRadius: BorderRadius.circular(12),
                  borderColor: AppColors.white,
                  selectedBorderColor: AppColors.violet,
                  fillColor: AppColors.violet,
                  selectedColor: AppColors.white,
                  color: AppColors.white,
                  constraints:
                      const BoxConstraints(minHeight: 40, minWidth: 120),
                  isSelected: [_selectedIndex == 0, _selectedIndex == 1],
                  onPressed: (index) {
                    setState(() {
                      _selectedIndex = index;
                    });
                  },
                  children: const [
                    Text('용돈 보내기'),
                    Text('용돈 받기'),
                  ],
                ),
                const SizedBox(height: 40),
                _selectedIndex == 0
                    ? const SendTagging()
                    : const ReceiveTagging(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
