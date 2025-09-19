import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/common/state/ui_state.dart';
import 'package:kdkd_mobile/feature/child_collection/models/collection_model.dart';
import 'package:kdkd_mobile/feature/child_collection/models/create_collection_request.dart';
import 'package:kdkd_mobile/feature/child_collection/repositories/collection_api.dart';

class CollectionNotifier extends StateNotifier<UiState<List<CollectionModel>>> {
  final CollectionApi api;

  CollectionNotifier(this.api) : super(const Idle());

  /// 모으기 상자 목록 최초 로딩
  Future<void> fetchCollections({CollectionStatus? status}) async {
    state = const Loading();
    try {
      List<CollectionModel> collections;

      if (status == null) {
        // 전체 조회: 진행중과 완료를 모두 가져와서 합치기
        final inProgressFuture =
            api.getCollections(boxStatus: CollectionStatus.inProgress);
        final completedFuture =
            api.getCollections(boxStatus: CollectionStatus.success);

        final results = await Future.wait([inProgressFuture, completedFuture]);
        collections = [...results[0], ...results[1]];
      } else {
        collections = await api.getCollections(boxStatus: status);
      }

      state = Success(collections);
    } catch (e) {
      state = Failure(e, message: e.toString());
    }
  }

  /// 모으기 상자 목록 새로고침
  Future<void> refreshCollections({CollectionStatus? status}) async {
    final previousData = state.dataOrNull ?? [];
    state = Refreshing(previousData);
    try {
      List<CollectionModel> collections;

      if (status == null) {
        // 전체 조회: 진행중과 완료를 모두 가져와서 합치기
        final inProgressFuture =
            api.getCollections(boxStatus: CollectionStatus.inProgress);
        final completedFuture =
            api.getCollections(boxStatus: CollectionStatus.success);

        final results = await Future.wait([inProgressFuture, completedFuture]);
        collections = [...results[0], ...results[1]];
      } else {
        collections = await api.getCollections(boxStatus: status);
      }

      state = Success(collections);
    } catch (e) {
      state = Failure(e, message: e.toString());
    }
  }

  /// 새 모으기 상자 생성
  Future<CollectionModel?> createCollection({
    required CreateCollectionRequest request,
    String? imageFilePath,
  }) async {
    try {
      final newCollection = await api.createCollection(
        request: request,
        imageFilePath: imageFilePath,
      );

      // 생성 후 목록 새로고침 (현재 필터 상태 유지하며)
      final currentData = state.dataOrNull ?? [];
      if (currentData.isNotEmpty) {
        // 현재 데이터가 있으면 해당 필터 상태로 새로고침
        final hasInProgress = currentData
            .any((item) => item.status == CollectionStatus.inProgress);
        final hasCompleted =
            currentData.any((item) => item.status == CollectionStatus.success);

        if (hasInProgress && hasCompleted) {
          // 전체 필터
          await refreshCollections(status: null);
        } else if (hasInProgress) {
          // 진행중 필터
          await refreshCollections(status: CollectionStatus.inProgress);
        } else {
          // 완료 필터
          await refreshCollections(status: CollectionStatus.success);
        }
      } else {
        // 데이터가 없었으면 전체 조회
        await fetchCollections(status: null);
      }

      return newCollection;
    } catch (e) {
      // 생성 실패해도 기존 상태는 유지
      rethrow;
    }
  }

  /// 상태 초기화
  void reset() {
    state = const Idle();
  }
}

/// 전체 모으기 상자 목록 Provider
final collectionProvider =
    StateNotifierProvider<CollectionNotifier, UiState<List<CollectionModel>>>(
        (ref) {
  final api = ref.watch(collectionApiProvider);
  return CollectionNotifier(api);
});

/// 진행중인 모으기 상자만 Provider
final inProgressCollectionProvider =
    StateNotifierProvider<CollectionNotifier, UiState<List<CollectionModel>>>(
        (ref) {
  final api = ref.watch(collectionApiProvider);
  return CollectionNotifier(api);
});

/// 완료된 모으기 상자만 Provider
final completedCollectionProvider =
    StateNotifierProvider<CollectionNotifier, UiState<List<CollectionModel>>>(
        (ref) {
  final api = ref.watch(collectionApiProvider);
  return CollectionNotifier(api);
});
