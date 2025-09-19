import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/button/custom_button_add.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_detail_modal.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_filter_section.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_box.dart';
import 'package:kdkd_mobile/feature/parent_mission/widgets/mission_add_form.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ChildCollectionPage extends StatefulWidget {
  const ChildCollectionPage({super.key});

  @override
  State<ChildCollectionPage> createState() => _ChildCollectionPageState();
}

class _ChildCollectionPageState extends State<ChildCollectionPage> {
  int _selectedFilterIndex = 0;
  String? _selectedBank;

  final List<Map<String, dynamic>> collectionItems = [
    {
      'name': '자전거',
      'price': 150000,
      'saved': 75000,
      'image': 'assets/images/collection.png',
    },
    {
      'name': '게임기',
      'price': 500000,
      'saved': 100000,
      'image': 'assets/images/collection.png',
    },
    {
      'name': '운동화',
      'price': 120000,
      'saved': 110000,
      'image': 'assets/images/collection.png',
    },
  ];

  void _showAddAccountStep1Modal() {
    String name = '';
    String price = '';

    CustomBottomModal.show(
      context: context,
      confirmText: '다음',
      onConfirm: () {
        Navigator.pop(context);
        _showAddAccountStep2Modal();
        // step2
      },
      child: AccountAddForm1(
        onNameChanged: (value) {
          name = value;
        },
        onPriceChanged: (value) {
          price = value;
        },
        onBankSelected: (value) {
          _selectedBank = value;
        },
      ),
    );
  }

  void _showAddAccountStep2Modal() {
    String price = '';

    CustomBottomModal.show(
      context: context,
      confirmText: '생성',
      onConfirm: () {
        Navigator.pop(context);
        // 통장 생성
      },
      child: AccountAddForm2(
        onPriceChanged: (value) {
          price = value;
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: MissionFilterSection(
                  selectedIndex: _selectedFilterIndex,
                  onSelect: (index) {
                    setState(() {
                      _selectedFilterIndex = index;
                    });
                  },
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final itemIndex = index ~/ 2;
                  if (index.isEven) {
                    final item = collectionItems[itemIndex];
                    return CollectionBoxItem(
                      onTap: () {
                        context.push(AppRoutes.childCollectionDetail);
                      },
                      name: item['name'] as String,
                      price: item['price'] as int,
                      saved: item['saved'] as int,
                      image: item['image'] as String,
                      isHorizontal: false,
                      showProgress: true,
                    );
                  }
                  return const SizedBox(height: 16); // Separator
                },
                childCount: collectionItems.isEmpty ? 0 : collectionItems.length * 2 - 1,
              ),
            ),
          ],
        ),
        Positioned(
          bottom: 36.0,
          right: 20.0,
          child: CustomButtonAdd(onPressed: _showAddAccountStep1Modal),
        ),
      ],
    );
  }
}

class AccountAddForm1 extends StatefulWidget {
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onPriceChanged;
  final Function(String?) onBankSelected;

  const AccountAddForm1({
    super.key,
    required this.onNameChanged,
    required this.onPriceChanged,
    required this.onBankSelected,
  });

  @override
  State<AccountAddForm1> createState() => _AccountAddForm1State();
}

class _AccountAddForm1State extends State<AccountAddForm1> {
  final List<String> _banks = ['KB국민은행', '신한은행', '우리은행', '하나은행'];
  String? _selectedBank;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextFieldWithLabel(title: "통장이름"),
          DottedLineSeparator(),
          CustomTextFieldWithLabel(title: "목표금액"),
          DottedLineSeparator(),
          CustomTextFieldWithLabel(title: "만기일"),
          DottedLineSeparator(),
          SelectPictureWidget(),
        ],
      ),
    );
  }
}

class AccountAddForm2 extends StatelessWidget {
  const AccountAddForm2({
    super.key,
    required this.onPriceChanged,
  });

  final ValueChanged<String> onPriceChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '강오리 님이 현재 정기 적금에 이체되고 있는',
          style: AppFonts.titleMedium.copyWith(fontSize: 16),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '금액은 매달',
              style: AppFonts.titleMedium.copyWith(fontSize: 16),
            ),
            Text(
              " 50,000원 ",
              style: AppFonts.headlineMedium.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
            Text(
              "이에요",
              style: AppFonts.titleMedium.copyWith(fontSize: 16),
            ),
          ],
        ),
        Divider(
          height: 60,
          thickness: 1.5,
          color: AppColors.primary,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '현재 잔액',
                style: AppFonts.titleMedium.copyWith(fontSize: 16),
              ),
              Text(
                '100,000',
                style: AppFonts.titleMedium.copyWith(fontSize: 16),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Text(
          '생성할 모으기 통장에 매달 저금할 금액을 입력해주세요',
          style: AppFonts.titleMedium.copyWith(fontSize: 14),
        ),
        SizedBox(
          height: 8,
        ),
        CustomTextField(),
        SizedBox(
          height: 56,
        ),
        Text(
          '저금할 금액을 다음에 설정하고 싶으면 생성을 눌러주세요',
          style: AppFonts.titleMedium.copyWith(fontSize: 14),
        ),
      ],
    );
  }
}
