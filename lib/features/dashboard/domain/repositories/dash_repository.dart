import 'package:aira/core/core.dart';
import 'package:aira/core/services/graphql_util.dart';
import 'package:aira/features/features.dart';

class DashRepository {
  DashRepository({
    required NetworkUtil networkUtil,
    required GraphqlUtil graphqlUtil,
  }) : _networkUtil = networkUtil,
       _graphqlUtil = graphqlUtil;

  late final NetworkUtil _networkUtil;
  late final GraphqlUtil _graphqlUtil;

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
      throw Exception(e);
    }
  }

  Future<MetadataDto> fetchAnimeById(String id) async {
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
