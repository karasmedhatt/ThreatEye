import '../entities/attack_alert_entity.dart';

abstract class AlertsRepository {
  Future<List<AttackAlertEntity>> getAlerts();
}
