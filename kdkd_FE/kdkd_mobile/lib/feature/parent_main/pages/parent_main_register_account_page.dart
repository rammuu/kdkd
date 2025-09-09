import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_main/providers/account_provider.dart';

class ParentMainRegisterAccountPage extends ConsumerWidget {
  const ParentMainRegisterAccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(accountProvider);

    return Scaffold(
      appBar: CustomAppBar(isLogo: false, title: '내 계좌 등록', useBackspace: true),
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => FocusScope.of(context).unfocus(), // 다른 곳 터치 시 키보드 닫기
        child: SafeArea(
          bottom: true,
          child: CustomScrollView(
            slivers: [
              const _RenderCard(),

              // 은행 선택
              // ! 백엔드에 어떻게 넘겨줄지 논의 필요
              _RenderInput(
                title: "은행",
                value: account.bank,
                readOnly: true,
                onTap: () async {
                  final selectedBank = await showBankPicker(context);

                  if (selectedBank != null) {
                    ref.read(accountProvider.notifier).setBank(selectedBank);
                  }
                },
              ),

              // 계좌번호
              // !TODO 계좌번호 자동 하이픈 추가, 길이 제한
              _RenderInput(
                title: "계좌번호",
                value: account.account,
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  ref.read(accountProvider.notifier).setAccount(value);
                },
              ),

              // 비밀번호
              _RenderInput(
                title: "비밀번호",
                value: account.password,
                keyboardType: TextInputType.number,
                obscureText: true,
                onChanged: (value) {
                  ref.read(accountProvider.notifier).setPassword(value);
                },
              ),

              // 등록 버튼
              // !버튼 위젯 완성 시 변경
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
                  child: ElevatedButton(
                    onPressed: () {
                      // 등록 버튼 누를 때 accountProvider 값 확인 가능
                      print(account.bank);
                      print(account.account);
                      print(account.password);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size.fromHeight(48),
                    ),
                    child: const Text("등록"),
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

Future<String?> showBankPicker(BuildContext context) {
  final banks = [
    // 대형 시중은행
    "KB국민은행", "신한은행", "우리은행", "KEB하나은행",

    // 지방은행
    "부산은행", "대구은행", "광주은행", "전북은행", "경남은행", "제주은행",

    // 인터넷전문은행
    "카카오뱅크", "케이뱅크", "토스뱅크",

    // 특수·국책은행
    "NH농협은행", "IBK기업은행", "KDB산업은행", "한국수출입은행", "수협은행",
  ];

  int selectedIndex = 0;

  return CustomBottomModal.show<String>(
    context: context,
    confirmText: "선택",
    onConfirm: () {
      context.pop(banks[selectedIndex]);
    },
    child: SizedBox(
      height: 250,
      child: ListWheelScrollView.useDelegate(
        itemExtent: 48,
        perspective: 0.002,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: (index) {
          selectedIndex = index;
        },
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: banks.length,
          builder: (context, index) {
            return Center(child: Text(banks[index], style: const TextStyle(fontSize: 18)));
          },
        ),
      ),
    ),
  );
}

class _RenderCard extends StatelessWidget {
  const _RenderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 36, left: 36, right: 36),
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: Container(
            decoration: BoxDecoration(color: AppColors.violet, borderRadius: BorderRadius.circular(16)),
            // ! Add Button 추가
            child: const Center(),
          ),
        ),
      ),
    );
  }
}

class _RenderInput extends StatelessWidget {
  const _RenderInput({
    super.key,
    required this.title,
    this.value,
    this.onChanged,
    this.onTap,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
  });

  final String title;
  final String? value;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 24, left: 36, right: 36),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.darkGray),
            ),
            CustomTextField(
              value: value,
              onChanged: onChanged,
              onTap: onTap,
              readOnly: readOnly,
              keyboardType: keyboardType,
              obscureText: obscureText,
            ),
          ],
        ),
      ),
    );
  }
}
