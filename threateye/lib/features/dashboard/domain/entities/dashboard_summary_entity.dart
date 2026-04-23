class DashboardSummaryEntity {
  final int totalAlerts;
  final int criticalAlerts;
  final int activeIncidents;
  final String systemStatus;

  DashboardSummaryEntity({
    required this.totalAlerts,
    required this.criticalAlerts,
    required this.activeIncidents,
    required this.systemStatus,
  });
}
