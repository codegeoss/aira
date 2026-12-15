import 'package:aira/common/common.dart';
import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';

abstract class DashRepository {
  Future<TraceMoeDto> searchAnime(String filePath);
  Future<MetadataDto> fetchAnimeById(int id);
}

class DashRepositoryImpl implements DashRepository {
  new({required this._networkUtil, required this._graphqlUtil});

  late final NetworkUtil _networkUtil;
  late final GraphqlUtil _graphqlUtil;

  @override
  Future<TraceMoeDto> searchAnime(String filePath) async {
    try {
      final response = await _networkUtil.multipartReq(
        Endpoints.searchAnime,
        fileKey: 'image',
        filePath: filePath,
        body: {},
      );
      return TraceMoeDto.fromJson(response);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<MetadataDto> fetchAnimeById(int id) async {
    try {
      final response = await _graphqlUtil.query(
        Queries.fetchAnimeById,
        variables: {'aniId': id},
      );
      return MetadataDto.fromJson(response);
    } catch (_) {
      rethrow;
    }
  }
}
