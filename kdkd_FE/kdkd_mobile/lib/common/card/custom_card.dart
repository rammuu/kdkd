import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class CustomCard extends StatefulWidget {
  final String accountName;
  final String accountNumber;
  final String balance;
  final String characterImagePath;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const CustomCard({
    super.key,
    required this.accountName,
    required this.accountNumber,
    required this.balance,
    required this.characterImagePath,
    this.width = 321,
    this.height = 180,
    this.onTap,
  });

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.97,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onTap?.call();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          width: widget.width,
          height: widget.height,
          clipBehavior: Clip.antiAlias, // overflow: hidden
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const [
              BoxShadow(
                color: AppColors.basicShadow,
                blurRadius: 11.8,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              // 캐릭터 이미지
              Positioned(
                top: -15,
                right: -35,
                child: Transform.rotate(
                  angle: -13.72 * (math.pi / 180),
                  child:
                      widget.characterImagePath.toLowerCase().endsWith('.svg')
                      ? SvgPicture.asset(
                          widget.characterImagePath,
                          width: 249,
                          height: 249,
                        )
                      : Image.asset(
                          widget.characterImagePath,
                          width: 249,
                          height: 249,
                        ),
                ),
              ),
              // 계좌 이름
              Positioned(
                top: 14,
                left: 18,
                child: Text(
                  widget.accountName,
                  style: AppFonts.headlineLarge.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
              // 계좌 번호
              Positioned(
                top: 43,
                left: 18,
                child: Text(
                  widget.accountNumber,
                  style: AppFonts.bodySmall.copyWith(color: AppColors.white),
                ),
              ),
              // 잔액
              Positioned(
                bottom: 15,
                left: 18,
                child: Text(
                  widget.balance,
                  style: AppFonts.headlineMedium.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
