import 'package:flutter/material.dart';
import 'package:flutter_naver_map/flutter_naver_map.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';

class ParentCollectionSpendDetailPage extends StatelessWidget {
  const ParentCollectionSpendDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        useBackspace: true,
        actionType: AppBarActionType.none,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _Map(),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 36),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CU 명지국제협성점',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -.5,
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text(
                    '부산 강서구 명지국제5로136번길 2 1층',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -.5,
                    ),
                  ),
                  SizedBox(
                    height: 8,
                  ),
                  Text(
                    '2025.09.03 11시 40분',
                    style: TextStyle(
                      color: AppColors.grayMedium,
                      fontSize: 20,
                      fontWeight: FontWeight.w400,
                      letterSpacing: -.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Map extends StatelessWidget {
  const _Map({super.key});

  @override
  Widget build(BuildContext context) {
    const seoulCityHall = NLatLng(37.5666, 126.979);
    final safeAreaPadding = MediaQuery.paddingOf(context);
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 36, vertical: 24),
      child: SizedBox(
        height: 320,
        child: NaverMap(
          options: NaverMapViewOptions(
            contentPadding: safeAreaPadding, // 화면의 SafeArea에 중요 지도 요소가 들어가지 않도록 설정하는 Padding. 필요한 경우에만 사용하세요.
            initialCameraPosition: NCameraPosition(target: seoulCityHall, zoom: 14),
          ),
          onMapReady: (controller) {
            final marker = NMarker(
              id: "city_hall", // Required
              position: seoulCityHall, // Required
              caption: NOverlayCaption(text: "서울시청"), // Optional
            );
            controller.addOverlay(marker); // 지도에 마커를 추가
            print("naver map is ready!");
          },
        ),
      ),
    );
  }
}
