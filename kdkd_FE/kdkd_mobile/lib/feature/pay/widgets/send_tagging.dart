import 'dart:async';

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

    _scanSub = _ble.scanForDevices(withServices: []).listen((device) {
      if (device.rssi > rssiThreshold) {
        _stopScan();
        _showConfirmDialog(device);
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
    // manufacturerData를 String으로 변환
    final manufacturerData =
        device.manufacturerData.isNotEmpty ? String.fromCharCodes(device.manufacturerData) : "알 수 없음";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("수신자 확인"),
        content: Text("상대 UUID: ${device.id}\nUser UUID: $manufacturerData\n송금하시겠습니까?"),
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
