import 'package:flutter/material.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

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

    // QR 코드 데이터 (앱 다운로드 링크나 결제용 문자열 넣기)
    final qrCode = QrCode(
      8,
      QrErrorCorrectLevel.H,
    )..addData('https://kdkd.app/download'); // TODO: 실제 데이터 넣기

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
