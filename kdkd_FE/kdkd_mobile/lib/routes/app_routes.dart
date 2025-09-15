import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kdkd_mobile/feature/auth/pages/sign_up_step_1_page.dart';
import 'package:kdkd_mobile/feature/auth/pages/sign_up_step_2_page.dart';
import 'package:kdkd_mobile/feature/auth/pages/sign_up_step_3_page.dart';
import 'package:kdkd_mobile/feature/child_collection/pages/child_collection_detail_page.dart';
import 'package:kdkd_mobile/feature/child_loan/pages/child_loan_step01.dart';
import 'package:kdkd_mobile/feature/child_loan/pages/child_loan_step02.dart';
import 'package:kdkd_mobile/feature/child_loan/pages/child_loan_step03.dart';
import 'package:kdkd_mobile/feature/child_loan/pages/child_loan_step04.dart';
import 'package:kdkd_mobile/feature/child_main/pages/child_main_history_page.dart';
import 'package:kdkd_mobile/feature/child_main/pages/child_main_register_account_page.dart';
import 'package:kdkd_mobile/feature/child_main/pages/child_root_page.dart';
import 'package:kdkd_mobile/feature/common/pages/setting_page.dart';
import 'package:kdkd_mobile/feature/common/pages/splash_page.dart';
import 'package:kdkd_mobile/feature/common/pages/test_page.dart';
import 'package:kdkd_mobile/feature/nfc/pages/nfc_page.dart';
import 'package:kdkd_mobile/feature/parent_collection/pages/parent_collection_analysis_page.dart';
import 'package:kdkd_mobile/feature/parent_collection/pages/parent_collection_detail_page.dart';
import 'package:kdkd_mobile/feature/parent_collection/pages/parent_collection_history_page.dart';
import 'package:kdkd_mobile/feature/parent_collection/pages/parent_collection_spend_detail_page.dart';
import 'package:kdkd_mobile/feature/parent_main/pages/parent_main_create_code_page.dart';
import 'package:kdkd_mobile/feature/parent_main/pages/parent_main_history_page.dart';
import 'package:kdkd_mobile/feature/parent_main/pages/parent_main_register_account_page.dart';
import 'package:kdkd_mobile/feature/parent_main/pages/parent_root_page.dart';

import '../feature/auth/pages/login/login_page.dart';

class AppRoutes {
  static const home = '/';
  static const login = '/auth/login';
  static const signUpStep1 = '/auth/sign-up/1';
  static const signUpStep2 = '/auth/sign-up/2';
  static const signUpStep3 = '/auth/sign-up/3';
  static const splash = '/splash';

  static const parentRoot = '/parent';
  static const childRoot = '/child';

  static const parentMainRegisterAccount = '/parent/register-account';
  static const parentMainCreateCode = '/parent/create-code';
  static const parentMainHistory = '/parent/history';

  static const parentMission = '/parent/mission';
  static const parentCollectionDetail = '/parent/collection/detail';
  static const parentCollectionHistory = '/parent/collection/history';
  static const parentCollectionSpendDetail = '/parent/collection/spend/detail';
  static const parentCollectionAnalysis = '/parent/collection/analysis';

  static const childRegisterAccount = '/child/register-account';
  static const childMainHistory = '/child/history';
  static const childCollectionDetail = '/child/collection/detail';
  static const childLoanStep01 = '/child/loan/step01';
  static const childLoanStep02 = '/child/loan/step02';
  static const childLoanStep03 = '/child/loan/step03';
  static const childLoanStep04 = '/child/loan/step04';

  static const setting = '/setting';

  static const nfc = '/nfc';

  static const test = '/test';
}

/// 공통 전환: 기본 슬라이드
CustomTransitionPage<T> _slidePage<T>({
  required Widget child,
  required LocalKey key,
  Offset begin = const Offset(1, 0), // 오른쪽 → 왼쪽
}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween(begin: begin, end: Offset.zero).chain(CurveTween(curve: Curves.easeOutCubic));
      return SlideTransition(position: animation.drive(tween), child: child);
    },
  );
}

/// 페이드 전환 (원하면 라우트별로 사용)
CustomTransitionPage<T> _bottomUpPage<T>({
  required Widget child,
  required LocalKey key,
}) {
  return CustomTransitionPage<T>(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final tween = Tween<Offset>(
        begin: const Offset(0, 1), // 아래에서 시작 (y=1)
        end: Offset.zero, // 원래 위치 (y=0)
      ).chain(CurveTween(curve: Curves.easeInOut));

      return SlideTransition(
        position: animation.drive(tween),
        child: child,
      );
    },
  );
}

final GoRouter appRouter = GoRouter(
  // initialLocation: AppRoutes.childLoanStep04,
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      pageBuilder: (context, state) => _slidePage(child: const LoginPage(), key: state.pageKey), // 로그인은 페이드
    ),
    GoRoute(
      path: AppRoutes.signUpStep1,
      pageBuilder: (context, state) => _slidePage(child: const SignUpStep1Page(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.signUpStep2,
      pageBuilder: (context, state) => _slidePage(child: const SignUpStep2Page(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.signUpStep3,
      pageBuilder: (context, state) => _slidePage(child: const SignUpStep3Page(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.splash,
      pageBuilder: (context, state) => _slidePage(child: const SplashPage(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.parentRoot,
      pageBuilder: (context, state) => _slidePage(child: const ParentRootPage(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.parentMainRegisterAccount,
      pageBuilder: (context, state) => _slidePage(
        child: const ParentMainRegisterAccountPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.parentMainCreateCode,
      pageBuilder: (context, state) => _slidePage(
        child: const ParentMainCreateCodePage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.parentMainHistory,
      pageBuilder: (context, state) => _slidePage(child: const ParentMainHistoryPage(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.parentCollectionDetail,
      pageBuilder: (context, state) => _slidePage(
        child: const ParentCollectionDetailPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.parentCollectionHistory,
      pageBuilder: (context, state) => _slidePage(
        child: const ParentCollectionHistoryPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.parentCollectionSpendDetail,
      pageBuilder: (context, state) => _slidePage(
        child: const ParentCollectionSpendDetailPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.parentCollectionAnalysis,
      pageBuilder: (context, state) => _slidePage(
        child: const ParentCollectionAnalysisPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childRoot,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildRootPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childRegisterAccount,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildRegisterAccountPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childMainHistory,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildMainHistoryPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childCollectionDetail,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildCollectionDetailPage(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childLoanStep01,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildLoanStep01(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childLoanStep02,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildLoanStep02(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childLoanStep03,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildLoanStep03(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.childLoanStep04,
      pageBuilder: (context, state) => _slidePage(
        child: const ChildLoanStep04(),
        key: state.pageKey,
      ),
    ),
    GoRoute(
      path: AppRoutes.setting,
      pageBuilder: (context, state) => _slidePage(
        child: const SettingPage(),
        key: state.pageKey,
      ), // 로그인은 페이드
    ),
    GoRoute(
      path: AppRoutes.nfc,
      pageBuilder: (context, state) => _bottomUpPage(child: const NfcPage(), key: state.pageKey),
    ),
    GoRoute(
      path: AppRoutes.test,
      pageBuilder: (context, state) => _slidePage(child: const TestPage(), key: state.pageKey),
    ),
  ],
);
