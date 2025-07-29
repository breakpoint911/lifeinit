import '../../domain/entities/expiring_item.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../datasources/dashboard_remote_datasource.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardRemoteDataSource remoteDataSource;

  DashboardRepositoryImpl(this.remoteDataSource);

  @override
  Stream<List<ExpiringItem>> getUpcomingExpiries() =>
      remoteDataSource.getUpcomingExpiries();

  @override
  Future<int> getTotalItemCount() => remoteDataSource.getTotalItemCount();
}
