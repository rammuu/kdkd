import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/appbar/custom_app_bar.dart';
import 'package:kdkd_mobile/common/button/custom_button_Large.dart';
import 'package:kdkd_mobile/common/text_field/custom_text_field_with_label.dart';
import 'package:kdkd_mobile/core/theme/colors.dart';
import 'package:kdkd_mobile/feature/pay/providers/pay_provider.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScannerPage extends ConsumerStatefulWidget {
  const QrScannerPage({super.key});
  @override
  ConsumerState<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends ConsumerState<QrScannerPage> {
  final MobileScannerController cameraController = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
  );
  final TextEditingController _amountController = TextEditingController();
  String? scannedData;
  bool _isScanning = false;

  @override
  void dispose() {
    cameraController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (!_isScanning) return;

    final barcodes = capture.barcodes;
    if (barcodes.isNotEmpty) {
      final String? rawValue = barcodes.first.rawValue;
      if (rawValue != null) {
        print('스캔된 QR 데이터: $rawValue');
        setState(() {
          scannedData = rawValue;
          _isScanning = false;
        });
        _processScannedData(rawValue);
      }
    }
  }

  void _processScannedData(String childUuid) async {
    final amount = int.tryParse(_amountController.text.trim());
    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("올바른 금액을 입력해주세요")),
      );
      return;
    }

    // 결제 실행
    try {
      final success = await ref.read(payProvider.notifier).postPay(
            childUuid: childUuid,
            amount: amount,
          );

      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("$childUuid 계정의 $amount원 결제 완료되었습니다!")),
        );
        _amountController.clear();
        setState(() {
          scannedData = null;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("결제에 실패했습니다")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("결제 실패: ${e.toString()}")),
      );
    }
  }

  void _startScan() {
    if (_amountController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("결제할 금액을 입력해주세요")),
      );
      return;
    }

    setState(() {
      _isScanning = true;
      scannedData = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: "QR 결제",
        useBackspace: true,
        actionType: AppBarActionType.none,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // 카메라 영역
            Container(
              height: 300,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _isScanning ? AppColors.mint : AppColors.grayBorder,
                  width: 2,
                ),
              ),
              clipBehavior: Clip.hardEdge,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: MobileScanner(
                      controller: cameraController,
                      onDetect: _onDetect,
                    ),
                  ),
                  if (!_isScanning)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        color: Colors.black54,
                        child: const Center(
                          child: Text(
                            "금액 입력 후\n결제하기 버튼을 눌러주세요",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // 금액 입력
            CustomTextFieldWithLabel(
              title: "결제 금액",
              controller: _amountController,
              keyboardType: TextInputType.number,
              onChanged: (value) {
                setState(() {});
              },
            ),

            const SizedBox(height: 32),

            // 스캔하기 버튼
            CustomButtonLarge(
              text: _isScanning ? "결제 중..." : "결제하기",
              onPressed: _isScanning ? null : _startScan,
            ),

            const SizedBox(height: 24),

            // 스캔 결과 표시
            if (scannedData != null)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.mint.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.mint),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "결제 완료!",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.mint,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "결제된 데이터: ${scannedData!.length > 20 ? '${scannedData!.substring(0, 20)}...' : scannedData!}",
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.grayText,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
