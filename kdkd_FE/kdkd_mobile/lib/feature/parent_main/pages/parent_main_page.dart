import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/child_card_section_widget.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/monthly_and_expense_card_widget.dart';
import 'package:kdkd_mobile/feature/parent_main/widgets/parent_card_widget.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ParentMainPage extends StatelessWidget {
  const ParentMainPage({super.key});

  //! TODO 계좌 정보 불러오기
  //! 자녀 및 내 계좌

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.only(top: 36, left: 36, right: 36),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SmallVerticalCardWidget(
                      onTap: () {
                        // 카드 정보가 있을 때 ->
                        context.push(AppRoutes.parentMainHistory);
                        // 카드 정보가 없을 때 ->
                        // context.push(AppRoutes.parentMainRegisterAccount);
                      },
                      accountName: "부모 이름",
                      accountNumber: "1234567-01-12345",
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: AspectRatio(
                      aspectRatio: 148 / 216,
                      child: MonthlyAndExpenseCardWidget(
                        isParent: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          ChildCardSectionWidget(),
        ],
      ),
    );
  }
}
