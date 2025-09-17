# KDKD Mobile 프로젝트 개선 TODO

## 📊 현재 상태
- **분석 날짜**: 2025-09-17
- **Flutter 버전**: 3.6.0+
- **발견된 이슈**: 68개 (flutter analyze 결과)
- **총 Dart 파일**: 100+ 개
- **프로젝트 구조**: Feature-based 아키텍처 적용

---

## 🔥 우선순위 1 - 즉시 수정 필요

### 1.1 파일명 규칙 위반 수정
```
❌ 현재 문제:
- lib/common/button/custom_button_Large.dart
- lib/common/card/custom_NFC_card.dart

✅ 수정 방법:
- custom_button_large.dart
- custom_nfc_card.dart
```

### 1.2 사용하지 않는 코드 제거 (19개)
#### 변수/필드 정리:
- `lib/core/notification/notification_provider.dart:12` - unused local variable 'fcm'
- `lib/feature/child_collection/pages/child_collection_page.dart:24` - unused field '_selectedBank'
- `lib/feature/child_collection/pages/child_collection_page.dart:157` - unused field '_banks'
- `lib/feature/parent_collection/widgets/collection_box.dart:98` - unused local variable 'progress'
- `lib/feature/parent_mission/widgets/mission_item.dart:22` - unused local variable 'boxColor'

#### Import 정리:
- `lib/feature/child_main/widgets/character_display.dart:3` - unused import colors.dart
- `lib/feature/child_main/widgets/character_display.dart:4` - unused import fonts.dart

#### 매개변수 정리:
- `lib/feature/common/pages/setting_page.dart:147` - unused parameter 'key'
- `lib/feature/parent_collection/pages/parent_collection_spend_detail_page.dart:69` - unused parameter 'key'

### 1.3 디버그 코드 제거 (17개)
#### print() 문을 로깅 시스템으로 대체:
```dart
// 현재 문제가 있는 파일들:
- lib/feature/auth/data/api/kako_login_api.dart:23
- lib/feature/auth/data/auth_api.dart:64, 80, 104
- lib/feature/auth/pages/sign_up_step_2_page.dart:98
- lib/feature/child_main/widgets/render_card_stack.dart:65
- lib/feature/child_mission/provider/mission_provider.dart:21
- lib/feature/parent_collection/pages/parent_collection_spend_detail_page.dart:91
- lib/feature/parent_main/pages/parent_main_register_account_page.dart:108-110
- lib/feature/parent_main/providers/account_provider.dart:23
- lib/feature/pay/pages/qr_scnner_page.dart:30
- lib/feature/pay/widgets/payment.dart:22
- lib/main.dart:48, 51, 77

// 권장 대체 방법:
import 'dart:developer' as developer;
developer.log('메시지', name: 'AppName');
```

---

## ⚡ 우선순위 2 - 단기 개선 (1-2주)

### 2.1 의존성 업데이트
```yaml
# 현재 → 최신 버전
flutter_riverpod: 2.6.1 → 3.0.0  # Breaking changes 주의
permission_handler: 11.4.0 → 12.0.1
fl_chart: 1.1.0 → 1.1.1
flutter_lints: 5.0.0 → 6.0.0

# 업데이트 명령어:
flutter pub upgrade --major-versions
```

### 2.2 Deprecated API 수정 (11개)
#### withOpacity → withValues 변경:
```dart
// 현재 (deprecated):
Colors.blue.withOpacity(0.5)

// 수정 후:
Colors.blue.withValues(alpha: 0.5)
```

#### Radio 위젯 업데이트:
```dart
// lib/common/button/custom_button_radio.dart에서
// groupValue, onChanged 매개변수를 RadioGroup으로 대체 필요
```

### 2.3 보안 강화
#### 하드코딩된 값 환경변수화:
```dart
// lib/main.dart:44 - 네이버 맵 클라이언트 ID
// 현재:
clientId: '2r0an6fpqn',

// 수정 후:
clientId: dotenv.env['NAVER_MAP_CLIENT_ID']!,
```

#### .env 파일 구조화:
```env
# API 설정
BASE_URL=http://j13e106.p.ssafy.io:8080/
ENABLE_LOG=true

# 외부 서비스
NAVER_MAP_CLIENT_ID=your_client_id
GOOGLE_SIGN_IN_CLIENT_ID=your_client_id

# Firebase 설정
FCM_PROJECT_ID=your_project_id
```

---

## 🏗️ 우선순위 3 - 중기 개선 (1-2개월)

### 3.1 코드 구조 개선
#### 큰 파일 리팩토링 (250+ 라인):
- `lib/feature/child_collection/pages/child_collection_page.dart` (259줄)
- `lib/feature/child_main/pages/child_main_page.dart` (250줄)
- `lib/routes/app_routes.dart` (251줄)

#### 컴포넌트 분리 전략:
```dart
// 예시: child_collection_page.dart
├── widgets/
│   ├── collection_header.dart
│   ├── bank_selector.dart
│   ├── spending_list.dart
│   └── collection_summary.dart
└── child_collection_page.dart (main widget only)
```

### 3.2 상태 관리 개선
#### AuthInterceptor 토큰 관리 완성:
```dart
// lib/core/network/dio_client.dart:20
// TODO 주석 제거하고 실제 구현
dio.interceptors.add(AuthInterceptor(
  loadAccessToken: () async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }
));
```

#### Provider 에러 처리 강화:
```dart
// lib/feature/child_main/providers/accout_provider.dart
// 현재 빈 catch 블록들을 적절한 에러 처리로 대체
```

### 3.3 테스트 코드 추가
```
test/
├── unit/
│   ├── providers/
│   ├── repositories/
│   └── utils/
├── widget/
│   ├── common/
│   └── feature/
└── integration/
    ├── auth_flow_test.dart
    ├── payment_flow_test.dart
    └── mission_flow_test.dart
```

---

## 🚀 우선순위 4 - 장기 개선 (3개월+)

### 4.1 성능 최적화
#### 애니메이션 최적화:
```dart
// lib/routes/app_routes.dart
// 모든 페이지에 동일한 슬라이드 애니메이션 적용 중
// 페이지 특성에 맞는 애니메이션 차별화 필요
```

#### 이미지 최적화:
```yaml
# pubspec.yaml에 이미지 최적화 도구 추가
dev_dependencies:
  flutter_launcher_icons: ^0.14.4
  # 추가 권장:
  # flutter_native_splash: ^2.3.2  # 스플래시 스크린 최적화
```

#### 번들 크기 최적화:
```dart
// main.dart에서 조건부 import 고려
import 'firebase_options_dev.dart' if (dart.library.io) 'firebase_options_prod.dart';
```

### 4.2 UX/UI 개선
#### 로딩 상태 관리:
```dart
// 모든 비동기 작업에 로딩 인디케이터 추가
// common/state/ui_state.dart 활용도 향상
```

#### 에러 메시지 다국화:
```dart
// 현재 한국어만 지원, 영어 지원 확장
// lib/l10n/ 디렉토리 구성
```

### 4.3 DevOps 개선
#### CI/CD 파이프라인:
```yaml
# .github/workflows/flutter.yml
name: Flutter CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter analyze
      - run: flutter test
```

#### 코드 품질 관리:
```yaml
# analysis_options.yaml 강화
linter:
  rules:
    require_trailing_commas: true
    # 추가 권장 규칙:
    avoid_print: true
    prefer_const_constructors: true
    use_key_in_widget_constructors: true
```

---

## 📋 체크리스트

### 즉시 수정 (이번 주)
- [ ] 파일명 snake_case 변경 (2개)
- [ ] print() 문 제거 (17개)
- [ ] unused 코드 제거 (19개)
- [ ] deprecated API 수정 (11개)

### 단기 개선 (다음 주)
- [ ] 의존성 업데이트
- [ ] .env 파일 구조화
- [ ] 하드코딩 값 환경변수화
- [ ] 보안 강화

### 중기 개선 (1-2개월)
- [ ] 큰 파일 리팩토링 (3개)
- [ ] 토큰 관리 구현
- [ ] 테스트 코드 작성
- [ ] 에러 처리 개선

### 장기 개선 (3개월+)
- [ ] 성능 최적화
- [ ] UX/UI 개선
- [ ] CI/CD 구축
- [ ] 코드 품질 관리 체계 구축

---

## 🔍 모니터링 지표
- **코드 품질**: flutter analyze 이슈 0개 목표
- **테스트 커버리지**: 80% 이상 목표
- **빌드 시간**: 현재 대비 20% 단축 목표
- **앱 크기**: 불필요한 의존성 제거로 10% 감소 목표

---

*마지막 업데이트: 2025-09-17*
*분석자: Claude Code Assistant*