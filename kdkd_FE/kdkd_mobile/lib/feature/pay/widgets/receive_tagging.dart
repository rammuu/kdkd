import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_ble_peripheral/flutter_ble_peripheral.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/core/theme/fonts.dart';

class ReceiveTagging extends StatefulWidget {
  const ReceiveTagging({super.key});

  @override
  State<ReceiveTagging> createState() => _ReceiveTaggingState();
}

class _ReceiveTaggingState extends State<ReceiveTagging> {
  final _blePeripheral = FlutterBlePeripheral();
  Timer? _timer;
  int _remainingSeconds = 60;
  bool _isRequesting = true;

  @override
  void initState() {
    super.initState();
    _startAdvertising();
    _startTimer();
  }

  Future<void> _startAdvertising() async {
    try {
      // 자녀 고유 UUID (계좌 UUID 등)
      const userUuid = "12345678-1234-5678-1234-56789abcdef0";

      // UUID를 byte 배열로 변환
      final uuidBytes = Uint8List.fromList(userUuid.codeUnits);

      final advertiseData = AdvertiseData(
        includeDeviceName: true,
        manufacturerId: 1234,
        manufacturerData: uuidBytes,
      );

      await _blePeripheral.start(advertiseData: advertiseData);
      debugPrint("✅ BLE 광고 시작됨 (UUID: $userUuid)");
    } catch (e) {
      debugPrint("❌ BLE 광고 에러: $e");
    }
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() {
      _remainingSeconds = 60;
      _isRequesting = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 1) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          _isRequesting = false; // 요청 시간 종료
        });
        _blePeripheral.stop();
        debugPrint("⏹️ BLE 광고 종료됨");
      }
    });
  }

  void _retryRequest() {
    _startAdvertising();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _blePeripheral.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '용돈 받기',
          style: AppFonts.headlineLarge.copyWith(color: AppColors.white),
        ),
        const SizedBox(height: 24),
        _isRequesting
            ? Text(
                '요청 중... ($_remainingSeconds초)',
                style: AppFonts.titleSmall.copyWith(color: AppColors.white),
              )
            : Column(
                children: [
                  Text(
                    '시간 초과',
                    style: AppFonts.titleSmall.copyWith(color: AppColors.redError),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retryRequest,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.violet,
                      foregroundColor: AppColors.white,
                    ),
                    child: const Text("재요청"),
                  ),
                ],
              ),
      ],
    );
  }
}
