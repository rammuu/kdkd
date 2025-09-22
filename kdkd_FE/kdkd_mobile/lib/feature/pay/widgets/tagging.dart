import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/auth/models/profile_model.dart';
import 'package:kdkd_mobile/feature/auth/providers/profile_provider.dart';
import 'package:kdkd_mobile/feature/pay/widgets/receive_tagging.dart';
import 'package:kdkd_mobile/feature/pay/widgets/send_tagging.dart';

class Tagging extends ConsumerWidget {
  const Tagging({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileState = ref.watch(profileProvider);

    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset('assets/svgs/post.svg'),
                const SizedBox(height: 40),
                profileState.when(
                  idle: () => const SizedBox(),
                  loading: () => const CircularProgressIndicator(),
                  success: (profile, isFallback, fromCache) {
                    if (profile.r == role.PARENT) {
                      return const SendTagging();
                    } else {
                      return const ReceiveTagging();
                    }
                  },
                  failure: (error, message) => const SizedBox(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
