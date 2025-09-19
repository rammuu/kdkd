import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class SendTagging extends StatefulWidget {
  const SendTagging({super.key});

  @override
  State<SendTagging> createState() => _SendTaggingState();
}

class _SendTaggingState extends State<SendTagging> {
  final _ble = FlutterReactiveBle();
  final TextEditingController _amountController = TextEditingController();

  // KDKD 앱 전용 서비스 UUID (kdkd를 기반으로 생성)
  static const String _serviceUuid = "4B444444-4444-4444-4444-444444444444";
  final int rssiThreshold = -40;
  StreamSubscription<DiscoveredDevice>? _scanSub;
  Timer? _timer;
  int _remainingSeconds = 0;
  bool _isScanning = false;

  @override
  void dispose() {
    _scanSub?.cancel();
    _timer?.cancel();
    _amountController.dispose();
    super.dispose();
  }

  void _startScan() {
    if (_amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("보낼 금액을 입력하세요")),
      );
      return;
    }

    debugPrint("🔍 BLE 스캔 시작! 서비스 UUID: $_serviceUuid");

    setState(() {
      _isScanning = true;
      _remainingSeconds = 60;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remainingSeconds > 1) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _stopScan();
      }
    });

    _scanSub = _ble.scanForDevices(withServices: [Uuid.parse(_serviceUuid)]).listen((device) {
      debugPrint("📱 기기 발견! ID: ${device.id}, RSSI: ${device.rssi}, Name: ${device.name}");
      if (device.rssi > rssiThreshold) {
        debugPrint("✅ RSSI 조건 만족! 다이얼로그 표시");
        _stopScan();
        _showConfirmDialog(device);
      } else {
        debugPrint("❌ RSSI 너무 약함 (${device.rssi} > $rssiThreshold 필요)");
      }
    });
  }

  void _stopScan() {
    _scanSub?.cancel();
    _timer?.cancel();
    setState(() {
      _isScanning = false;
    });
  }

  void _showConfirmDialog(DiscoveredDevice device) {
    // manufacturerData에서 kdkd 앱 정보와 자녀 UUID 추출
    final manufacturerData = _parseManufacturerData(device.manufacturerData);

    if (!manufacturerData['isKdkdApp']) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("KDKD 앱이 아닙니다.")),
      );
      return;
    }

    final childUuid = manufacturerData['childUuid'] ?? "알 수 없음";
    final userName = manufacturerData['userName'] ?? "익명";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("수신자 확인"),
        content: Text("받는 사람: $userName\n자녀 UUID: $childUuid\n송금하시겠습니까?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _stopScan();
            },
            child: const Text("취소"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _sendMoney(device.id);
            },
            child: const Text("전송"),
          ),
        ],
      ),
    );
  }

  /// manufacturerData 파싱 함수
  /// 예상 데이터 형식: "kdkd|자녀UUID|사용자명"
  Map<String, dynamic> _parseManufacturerData(List<int> data) {
    debugPrint("🔍 받은 manufacturerData: $data");

    if (data.isEmpty) {
      debugPrint("❌ manufacturerData가 비어있음");
      return {'isKdkdApp': false};
    }

    try {
      // manufacturer ID (2바이트) 건너뛰고 실제 데이터만 추출
      final actualData = data.length > 2 ? data.sublist(2) : data;
      debugPrint("🔧 실제 데이터 (manufacturer ID 제거 후): $actualData");

      final dataString = utf8.decode(actualData);
      debugPrint("📝 변환된 문자열: '$dataString'");

      final parts = dataString.split('|');
      debugPrint("🔧 분할된 데이터: $parts");

      final isKdkdApp = parts.isNotEmpty && parts[0] == 'kdkd';
      debugPrint("✅ KDKD 앱 여부: $isKdkdApp (첫번째 부분: '${parts.isNotEmpty ? parts[0] : 'empty'}')");

      return {
        'isKdkdApp': isKdkdApp,
        'childUuid': parts.length > 1 ? parts[1] : null,
        'userName': parts.length > 2 ? parts[2] : null,
      };
    } catch (e) {
      debugPrint("❌ 파싱 에러: $e");
      return {'isKdkdApp': false};
    }
  }

  void _sendMoney(String receiverId) {
    final amount = _amountController.text;
    debugPrint("💸 $amount 원 송금 → $receiverId");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$amount 원 송금 완료!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '용돈 보내기',
          style: AppFonts.headlineLarge.copyWith(color: AppColors.white),
        ),
        const SizedBox(height: 24),
        CustomTextField(
          controller: _amountController,
          placeholder: "보낼 금액을 입력하세요",
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 24),
        _isScanning
            ? Column(
                children: [
                  Text(
                    "요청 중... ($_remainingSeconds초)",
                    style: AppFonts.titleSmall.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _stopScan,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.redError,
                      foregroundColor: AppColors.white,
                    ),
                    child: const Text("취소"),
                  ),
                ],
              )
            : ElevatedButton(
                onPressed: _startScan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.violet,
                  foregroundColor: AppColors.white,
                ),
                child: const Text("전송"),
              ),
      ],
    );
  }
}
