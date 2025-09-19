import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kdkd_mobile/core/network/dio_client.dart';
import 'package:kdkd_mobile/feature/child_collection/models/collection_model.dart';
import 'package:kdkd_mobile/feature/child_collection/models/create_collection_request.dart';

class CollectionApi {
  final Dio dio;

  CollectionApi(this.dio);

  /// 모으기 상자 목록 조회
  ///
  /// [boxStatus] 필터링할 상태 (IN_PROGRESS, SUCCESS) - 필수
  ///
  /// Returns [List<CollectionModel>] 모으기 상자 목록
  Future<List<CollectionModel>> getCollections({
    required CollectionStatus boxStatus,
  }) async {
    try {
      final response = await dio.get(
        '/boxes/list/children',
        queryParameters: {'boxStatus': boxStatus.value},
      );

      final List<dynamic> data = response.data as List<dynamic>;
      return data
          .map((json) => CollectionModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  /// 특정 모으기 상자 상세 조회
  ///
  /// [boxUuid] 조회할 상자의 UUID
  ///
  /// Returns [CollectionModel] 상자 상세 정보
  Future<CollectionModel> getCollection(String boxUuid) async {
    try {
      final response = await dio.get('/boxes/$boxUuid');
      return CollectionModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }

  /// 모으기 상자 생성
  ///
  /// [request] 모으기 상자 생성 요청 데이터
  /// [imageFile] 상자 이미지 파일 (선택사항)
  ///
  /// Returns [CollectionModel] 생성된 상자 정보
  Future<CollectionModel> createCollection({
    required CreateCollectionRequest request,
    String? imageFilePath,
  }) async {
    try {
      final formData = FormData();

      // requestSaveBoxInfo를 JSON 문자열로 추가
      formData.fields.add(
        MapEntry(
          'requestSaveBoxInfo',
          '{"boxName":"${request.boxName}","saving":${request.saving},"target":${request.target}}',
        ),
      );

      // 이미지 파일이 있는 경우 추가
      if (imageFilePath != null && imageFilePath.isNotEmpty) {
        formData.files.add(
          MapEntry(
            'file',
            await MultipartFile.fromFile(imageFilePath),
          ),
        );
      }

      final response = await dio.post(
        '/boxes',
        data: formData,
      );

      return CollectionModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }
}

// Provider 등록
final collectionApiProvider = Provider<CollectionApi>((ref) {
  final dio = ref.watch(dioProvider);
  return CollectionApi(dio);
});
