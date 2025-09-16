import 'package:flutter/material.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 36.0),
        child: AspectRatio(
          aspectRatio: 282 / 413,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xffFFD93D),
                  Color(0xff3DDC97),
                ],
              ),
            ),
            child: Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '자녀 이름',
                        style: AppFonts.headlineLarge,
                      ),
                      Text(
                        '0000000-00-00000',
                        style: AppFonts.bodySmall,
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: -10,
                  bottom: -70,
                  width: 188,
                  child: Image.asset('assets/images/kids_duck.png'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
