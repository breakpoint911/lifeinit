import '../entities/shared_category.dart';

abstract class SharedDataRepository {
  Stream<List<SharedCategory>> getSharedDataFrom({
    required String memberId,
    required String currentUserId,
  });
}
