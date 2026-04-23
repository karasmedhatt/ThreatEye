import '../../domain/entities/dashboard_summary_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../models/dashboard_summary_model.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<DashboardSummaryEntity> getDashboardSummary() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    return DashboardSummaryModel.mock();
  }
}
