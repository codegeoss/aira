import 'package:aira/core/core.dart';
import 'package:aira/features/features.dart';

class DashRepository {
  DashRepository({required NetworkUtil networkUtil})
    : _networkUtil = networkUtil;

  late final NetworkUtil _networkUtil;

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
}
