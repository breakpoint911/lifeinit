import '../entities/expiring_item.dart';

abstract class DashboardRepository {
  Stream<List<ExpiringItem>> getUpcomingExpiries();
  Future<int> getTotalItemCount();
}
