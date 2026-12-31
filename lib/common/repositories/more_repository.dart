import 'package:aira/common/common.dart';
import 'package:aira/features/features.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

abstract class MoreRepository {
  Future<bool> saveAnime({
    required String userId,
    required String image,
    required TraceMoeResultDto result,
  });

  Stream<List<TraceMoeResultDto>> fetchAnime(String userId);
}

class MoreRepositoryImpl implements MoreRepository {
  new({required this._firebaseFirestore});

  late final FirebaseFirestore _firebaseFirestore;
  final BuildFlavour _buildFlavour = AiraConfig.instance!.values.buildFlavour;

  String get _historiesCollection => switch (_buildFlavour) {
    .development => 'development_histories',
    .production => 'production_histories',
    _ => throw UnsupportedError('Unsupported build flavour: $_buildFlavour'),
  };

  CollectionReference<Map<String, dynamic>> get _historiesRef =>
      _firebaseFirestore.collection(_historiesCollection);

  @override
  Future<bool> saveAnime({
    required String userId,
    required String image,
    required TraceMoeResultDto result,
  }) async {
    try {
      final document = _historiesRef.doc();

      await document.set({
        'user_id': userId,
        'anilist': result.anilist.toJson(),
        'filename': result.filename,
        'duration': result.duration,
        'from': result.from,
        'to': result.to,
        'at': result.at,
        'similarity': result.similarity,
        'video': result.video,
        'image': image,
        'episode': result.episode?.value.toString(),
      });

      return true;
    } catch (_) {
      rethrow;
    }
  }

  @override
  Stream<List<TraceMoeResultDto>> fetchAnime(String userId) {
    try {
      return _historiesRef
          .where('user_id', isEqualTo: userId)
          .snapshots()
          .map(
            (snapshot) => snapshot.docs
                .map(
                  (document) => TraceMoeResultDto.fromJson({
                    ...document.data(),
                    'id': document.id,
                  }),
                )
                .toList(),
          );
    } catch (_) {
      rethrow;
    }
  }
}
