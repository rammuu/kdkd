import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:uuid/uuid.dart';

class Payment extends StatefulWidget {
  const Payment({super.key});

  @override
  State<Payment> createState() => _PaymentState();
}

class _PaymentState extends State<Payment> {
  late QrImage qrImage;

  @override
  void initState() {
    super.initState();

    // v4 UUID 생성
    const uuid = Uuid();
    final String transactionId = uuid.v4();
    print('생성된 QR 데이터 (UUID): $transactionId');

    final qrCode = QrCode(
      8,
      QrErrorCorrectLevel.H,
    )..addData(transactionId); // 생성된 UUID를 데이터로 사용

    qrImage = QrImage(qrCode);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 280,
        height: 280,
        child: PrettyQrView(
          qrImage: qrImage,
          decoration: const PrettyQrDecoration(
            // 둥글둥글한 심볼 스타일
            shape: PrettyQrSmoothSymbol(
              color: Color.fromARGB(255, 255, 255, 255), // 파스텔 블루톤
              roundFactor: 1, // 최대 둥글게
            ),
            // 로고 이미지 삽입
            image: PrettyQrDecorationImage(
              image: AssetImage('assets/images/kids_duck.png'),
              position: PrettyQrDecorationImagePosition.embedded, // 중앙 삽입
            ),
            // 배경색
          ),
        ),
      ),
    );
  }
}
