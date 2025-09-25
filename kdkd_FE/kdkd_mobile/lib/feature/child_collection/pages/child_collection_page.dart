import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/common/button/custom_button_add.dart';
import 'package:kdkd_mobile/common/modal/custom_bottom_modal.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';
import 'package:kdkd_mobile/core/theme/padding.dart';
import 'package:kdkd_mobile/feature/auth/providers/profile_provider.dart';
import 'package:kdkd_mobile/feature/child_collection/models/collection_model.dart';
import 'package:kdkd_mobile/feature/child_collection/models/create_collection_request.dart';
import 'package:kdkd_mobile/feature/child_collection/providers/collection_provider.dart';
import 'package:kdkd_mobile/feature/child_main/providers/auto_transfer_provider.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_detail_modal.dart';
import 'package:kdkd_mobile/feature/child_mission/widgets/mission_filter_section.dart';
import 'package:kdkd_mobile/feature/common/providers/user_account_provider.dart';
import 'package:kdkd_mobile/feature/parent_collection/widgets/collection_box.dart';
import 'package:kdkd_mobile/feature/parent_mission/widgets/mission_add_form.dart';
import 'package:kdkd_mobile/routes/app_routes.dart';

class ChildCollectionPage extends ConsumerStatefulWidget {
  const ChildCollectionPage({super.key});

  @override
  ConsumerState<ChildCollectionPage> createState() => _ChildCollectionPageState();
}

class _ChildCollectionPageState extends ConsumerState<ChildCollectionPage> {
  int _selectedFilterIndex = 0;

  // 폼 데이터 저장용 변수들
  String _boxName = '';
  String _targetAmount = '';
  String _savingAmount = '';
  String? _imageFilePath;

  @override
  void initState() {
    super.initState();
    // 페이지 진입 시 데이터 로드
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCollections();
    });
  }

  void _loadCollections() {
    CollectionStatus? status;
    switch (_selectedFilterIndex) {
      case 0:
        status = null; // 전체
        break;
      case 1:
        status = CollectionStatus.inProgress; // 진행중
        break;
      case 2:
        status = CollectionStatus.success; // 완료
        break;
    }
    ref.read(collectionProvider.notifier).fetchCollections(status: status);
  }

  void _showAddAccountStep1Modal() {
    // 기존 데이터로 초기화
    String tempBoxName = _boxName;
    String tempTargetAmount = _targetAmount;

    CustomBottomModal.show(
      context: context,
      confirmText: '다음',
      onConfirm: () {
        // 입력 검증
        if (tempBoxName.trim().isEmpty || tempTargetAmount.trim().isEmpty) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('모든 필드를 입력해주세요.')),
          );
          return;
        }

        // 데이터 저장
        setState(() {
          _boxName = tempBoxName.trim();
          _targetAmount = tempTargetAmount.trim();
        });

        Navigator.pop(context);
        _showAddAccountStep2Modal();
      },
      child: AccountAddForm1(
        initialBoxName: tempBoxName,
        initialTargetAmount: tempTargetAmount,
        onNameChanged: (value) {
          tempBoxName = value;
        },
        onPriceChanged: (value) {
          tempTargetAmount = value;
        },
        onBankSelected: (value) {
          // _selectedBank = value; // 사용하지 않으므로 주석 처리
        },
        onImageSelected: (String? imagePath) {
          // 이미지 선택 시 경로 저장
          setState(() {
            _imageFilePath = imagePath;
          });
        },
      ),
    );
  }

  void _showAddAccountStep2Modal() {
    // 기존 저금 금액으로 초기화
    String tempSavingAmount = _savingAmount;

    CustomBottomModal.show(
      context: context,
      confirmText: '생성',
      onConfirm: () async {
        // Step2에서 입력한 저금 금액 저장
        setState(() {
          _savingAmount = tempSavingAmount.trim();
        });

        Navigator.pop(context);

        try {
          // 로딩 표시
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('모으기 상자를 생성중입니다...')),
          );

          // API 요청 데이터 생성
          final request = CreateCollectionRequest(
            boxName: _boxName,
            saving: _parseSavingAmount(_savingAmount),
            target: _parseTargetAmount(_targetAmount),
          );

          // API 호출
          final result = await ref.read(collectionProvider.notifier).createCollection(
                request: request,
                imageFilePath: _imageFilePath,
              );

          if (result != null) {
            // 성공 시 메시지 표시 및 데이터 초기화
            if (mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$_boxName 모으기 상자가 생성되었습니다!')),
              );
            }
            _resetFormData();
          }
        } catch (e) {
          // 실패 시 에러 메시지
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('생성 실패: ${e.toString()}')),
            );
          }
        }
      },
      child: AccountAddForm2(
        initialSavingAmount: tempSavingAmount,
        onPriceChanged: (value) {
          tempSavingAmount = value;
        },
      ),
    );
  }

  // 숫자 파싱 헬퍼 메서드들
  int _parseSavingAmount(String amount) {
    if (amount.trim().isEmpty) return 0;
    return int.tryParse(amount.replaceAll(',', '').replaceAll('원', '')) ?? 0;
  }

  int _parseTargetAmount(String amount) {
    if (amount.trim().isEmpty) return 0;
    return int.tryParse(amount.replaceAll(',', '').replaceAll('원', '')) ?? 0;
  }

  // 폼 데이터 초기화
  void _resetFormData() {
    setState(() {
      _boxName = '';
      _targetAmount = '';
      _savingAmount = '';
      _imageFilePath = null;
      // _selectedBank = null; // 사용하지 않으므로 주석 처리
    });
  }

  @override
  Widget build(BuildContext context) {
    final collectionState = ref.watch(collectionProvider);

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
            collectionState.when(
              idle: () => const SliverToBoxAdapter(
                child: SizedBox.shrink(),
              ),
              loading: () => const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 100),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ),
              success: (collections, isFallback, fromCache) {
                if (collections.isEmpty) {
                  return _buildEmptyState();
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final collection = collections[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CollectionBoxItem(
                          onTap: () {
                            context.push(AppRoutes.childCollectionDetail, extra: collection.boxUuid);
                          },
                          name: collection.boxName,
                          price: collection.target,
                          saved: collection.savedAmount,
                          image: collection.imageUrl ?? 'assets/images/collection.png',
                          isHorizontal: false,
                          showProgress: true,
                          remain: collection.remain,
                        ),
                      );
                    },
                    childCount: collections.length,
                  ),
                );
              },
              failure: (error, message) => SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 100),
                  child: Center(
                    child: Column(
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Colors.red,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          '데이터를 불러올 수 없습니다',
                          style: AppFonts.titleMedium,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _loadCollections,
                          child: const Text('다시 시도'),
                        ),
                      ],
                    ),
                  ),
                ),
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

  Widget _buildEmptyState() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppConst.padding, vertical: 100),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/svgs/box.svg',
                height: 80,
                width: 80,
                color: AppColors.grayMedium,
              ),
              const SizedBox(height: 24),
              Text(
                "갖고싶은 상품을 등록해\n꾸준히 목표 금액을 달성해 보세요!",
                style: AppFonts.titleMedium.copyWith(
                  color: AppColors.grayMedium,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AccountAddForm1 extends StatefulWidget {
  final String initialBoxName;
  final String initialTargetAmount;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<String> onPriceChanged;
  final Function(String?) onBankSelected;
  final Function(String?)? onImageSelected;

  const AccountAddForm1({
    super.key,
    this.initialBoxName = '',
    this.initialTargetAmount = '',
    required this.onNameChanged,
    required this.onPriceChanged,
    required this.onBankSelected,
    this.onImageSelected,
  });

  @override
  State<AccountAddForm1> createState() => _AccountAddForm1State();
}

class _AccountAddForm1State extends State<AccountAddForm1> {
  // final List<String> _banks = ['KB국민은행', '신한은행', '우리은행', '하나은행']; // 사용하지 않으므로 주석 처리
  // String? _selectedBank; // 사용하지 않으므로 주석 처리
  late TextEditingController _boxNameController;
  late TextEditingController _targetAmountController;

  @override
  void initState() {
    super.initState();
    _boxNameController = TextEditingController(text: widget.initialBoxName);
    _targetAmountController = TextEditingController(text: widget.initialTargetAmount);

    // 초기값 콜백 호출
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialBoxName.isNotEmpty) {
        widget.onNameChanged(widget.initialBoxName);
      }
      if (widget.initialTargetAmount.isNotEmpty) {
        widget.onPriceChanged(widget.initialTargetAmount);
      }
    });
  }

  @override
  void dispose() {
    _boxNameController.dispose();
    _targetAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextFieldWithLabel(
            title: "통장이름",
            controller: _boxNameController,
            onChanged: widget.onNameChanged,
          ),
          DottedLineSeparator(),
          CustomTextFieldWithLabel(
            title: "목표금액",
            controller: _targetAmountController,
            onChanged: widget.onPriceChanged,
            keyboardType: TextInputType.number,
            autoFormat: true,
          ),
          DottedLineSeparator(),
          SelectPictureWidget(
            onImageSelected: widget.onImageSelected,
          ),
        ],
      ),
    );
  }
}

class AccountAddForm2 extends ConsumerStatefulWidget {
  const AccountAddForm2({
    super.key,
    this.initialSavingAmount = '',
    required this.onPriceChanged,
  });

  final String initialSavingAmount;
  final ValueChanged<String> onPriceChanged;

  @override
  ConsumerState<AccountAddForm2> createState() => _AccountAddForm2State();
}

class _AccountAddForm2State extends ConsumerState<AccountAddForm2> {
  late TextEditingController _savingAmountController;

  @override
  void initState() {
    super.initState();
    _savingAmountController = TextEditingController(text: widget.initialSavingAmount);

    // 초기값 콜백 호출
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.initialSavingAmount.isNotEmpty) {
        widget.onPriceChanged(widget.initialSavingAmount);
      }
    });
  }

  @override
  void dispose() {
    _savingAmountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 이름 용
    final profile = ref.watch(profileProvider);

    // 계좌 잔액용
    final accountBalance = ref.watch(userAccountProvider);

    // 매달 용돈 조회용
    final autoTransfer = ref.watch(autoTransferProvider);

    // 사용자 이름 가져오기
    final userName = profile.when(
      idle: () => '사용자',
      loading: () => '사용자',
      success: (data, isFallback, fromCache) => data.name ?? '사용자',
      failure: (error, message) => '사용자',
    );

    // 자동이체 금액 가져오기
    final autoTransferAmount = autoTransfer.when(
      data: (amount) => amount ?? 0,
      loading: () => 0,
      error: (_, __) => 0,
    );

    // 계좌 잔액 가져오기
    final balance = accountBalance.when(
      idle: () => 0,
      loading: () => 0,
      success: (data, isFallback, fromCache) => data.balance ?? 0,
      failure: (error, message) => 0,
    );

    return Padding(
      padding: EdgeInsetsGeometry.symmetric(vertical: 24),
      child: Column(
        children: [
          Text(
            '$userName 님이 현재 정기 적금에 이체되고 있는',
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
                " ${autoTransferAmount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}원 ",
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
            padding: EdgeInsets.symmetric(horizontal: AppConst.padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '현재 잔액',
                  style: AppFonts.titleMedium.copyWith(fontSize: 16),
                ),
                Text(
                  '${balance.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')}원',
                  style: AppFonts.titleMedium.copyWith(fontSize: 16),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 8,
          ),
          Text(
            '생성할 모으기 상자에 매달 저금할 금액을 입력해주세요',
            style: AppFonts.titleMedium.copyWith(fontSize: 14),
          ),
          SizedBox(
            height: 8,
          ),
          CustomTextField(
            controller: _savingAmountController,
            onChanged: widget.onPriceChanged,
            keyboardType: TextInputType.number,
          ),
          SizedBox(
            height: 56,
          ),
          Text(
            '저금할 금액을 다음에 설정하고 싶으면 생성을 눌러주세요',
            style: AppFonts.titleMedium.copyWith(fontSize: 14),
          ),
        ],
      ),
    );
  }
}
