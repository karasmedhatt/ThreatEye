import '../../domain/entities/dashboard_summary_entity.dart';

class DashboardSummaryModel extends DashboardSummaryEntity {
  DashboardSummaryModel({
    required super.totalAlerts,
    required super.criticalAlerts,
    required super.activeIncidents,
    required super.systemStatus,
  });

  factory DashboardSummaryModel.mock() {
    return DashboardSummaryModel(
      totalAlerts: 142,
      criticalAlerts: 5,
      activeIncidents: 2,
      systemStatus: 'Warning',
    );
  }
}
