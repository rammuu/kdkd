import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_half_round.dart';
import 'package:kdkd_mobile/common/card/custom_card.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/feature/parent_main/providers/account_provider.dart';

class ChildRegisterAccountPage extends ConsumerWidget {
  const ChildRegisterAccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final account = ref.watch(accountProvider);

    return SafeArea(
      top: false,
      child: Scaffold(
        appBar: CustomAppBar(isLogo: false, title: '내 계좌 등록', useBackspace: true),
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () => FocusScope.of(context).unfocus(), // 다른 곳 터치 시 키보드 닫기
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 36,
                    vertical: 24,
                  ),
                  child: const CustomCard(
                    accountName: '',
                    accountNumber: '',
                    balance: '',
                  ),
                ),
              ),

              // 은행 선택
              // ! 백엔드에 어떻게 넘겨줄지 논의 필요
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 36,
                    vertical: 16,
                  ),
                  child: CustomTextFieldWithLabel(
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
                ),
              ),

              // 계좌번호
              // 계좌번호 자동 하이픈 추가, 길이 제한 (0000-00-0000000)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 36,
                    vertical: 16,
                  ),
                  child: CustomTextFieldWithLabel(
                    title: "계좌번호",
                    value: account.account,
                    keyboardType: TextInputType.number,
                    autoFormat: true,
                    onChanged: (value) {
                      // 숫자만 추출하여 저장 (하이픈 제거)
                      final numbersOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
                      ref.read(accountProvider.notifier).setAccount(numbersOnly);
                    },
                  ),
                ),
              ),

              // 비밀번호
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    horizontal: 36,
                    vertical: 16,
                  ),
                  child: CustomTextFieldWithLabel(
                    title: "비밀번호",
                    value: account.password,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    onChanged: (value) {
                      ref.read(accountProvider.notifier).setPassword(value);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: CustomButtonHalfRound(
          text: "등록",
          onPressed: () {
            print(account.bank);
            print(account.account);
            print(account.password);
          },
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
