import '../../domain/entities/shared_category.dart';
import '../../domain/repositories/shared_data_repository.dart';
import '../datasources/shared_data_remote_datasource.dart';

class SharedDataRepositoryImpl implements SharedDataRepository {
  final SharedDataRemoteDataSource remoteDataSource;

  SharedDataRepositoryImpl({required this.remoteDataSource});

  @override
  Stream<List<SharedCategory>> getSharedDataFrom({
    required String memberId,
    required String currentUserId,
  }) {
    return remoteDataSource.getSharedDataFrom(
      memberId: memberId,
      currentUserId: currentUserId,
    );
  }
}
