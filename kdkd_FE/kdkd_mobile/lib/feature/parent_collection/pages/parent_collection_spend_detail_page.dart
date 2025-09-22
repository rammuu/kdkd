import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/parent_common/models/payment_detail_model.dart';
import 'package:kdkd_mobile/feature/parent_common/providers/payments_detail_provider.dart';

class ParentCollectionSpendDetailPage extends ConsumerStatefulWidget {
  final String childUuid;
  final int accountItemSeq;

  const ParentCollectionSpendDetailPage({
    super.key,
    required this.childUuid,
    required this.accountItemSeq,
  });

  @override
  ConsumerState<ParentCollectionSpendDetailPage> createState() => _ParentCollectionSpendDetailPageState();
}

class _ParentCollectionSpendDetailPageState extends ConsumerState<ParentCollectionSpendDetailPage> {
  @override
  void initState() {
    super.initState();

    // 페이지 로드 시 상세 정보 가져오기
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(paymentDetailProvider.notifier).getPaymentDetail(
            widget.childUuid,
            widget.accountItemSeq,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final UiState<PaymentDetailModel> detailState = ref.watch(paymentDetailProvider);

    return Scaffold(
      appBar: CustomAppBar(
        useBackspace: true,
        actionType: AppBarActionType.none,
      ),
      body: detailState.when(
        idle: () => const Center(child: Text('Loading...')),
        loading: () => const Center(child: CircularProgressIndicator()),
        success: (data, isFallback, fromCache) => CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: _Map(
                latitude: data.latitude,
                longitude: data.longitude,
                storeName: data.merchandName,
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.merchandName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "주소",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      DateFormat('yyyy.MM.dd HH시 mm분').format(data.transactedAt),
                      style: const TextStyle(
                        color: AppColors.grayMedium,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        letterSpacing: -.5,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${NumberFormat('#,###').format(data.paymentBalance)}원',
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        letterSpacing: -.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        failure: (error, message) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                message ?? 'Failed to load detail',
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  ref.read(paymentDetailProvider.notifier).refresh(
                        widget.childUuid,
                        widget.accountItemSeq,
                      );
                },
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Map extends StatelessWidget {
  final double latitude;
  final double longitude;
  final String storeName;

  const _Map({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.storeName,
  });

  @override
  Widget build(BuildContext context) {
    final location = NLatLng(latitude, longitude);
    final safeAreaPadding = MediaQuery.paddingOf(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 24),
      child: SizedBox(
        height: 320,
        child: NaverMap(
          options: NaverMapViewOptions(
            contentPadding: safeAreaPadding,
            initialCameraPosition: NCameraPosition(target: location, zoom: 16),
          ),
          onMapReady: (controller) {
            final marker = NMarker(
              id: "store_location",
              position: location,
              caption: NOverlayCaption(text: storeName),
            );
            controller.addOverlay(marker);
          },
        ),
      ),
    );
  }
}
