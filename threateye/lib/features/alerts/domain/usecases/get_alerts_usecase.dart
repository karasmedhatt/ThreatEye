import '../entities/attack_alert_entity.dart';
import '../repositories/alerts_repository.dart';

class GetAlertsUseCase {
  final AlertsRepository repository;

  GetAlertsUseCase(this.repository);

  Future<List<AttackAlertEntity>> call() async {
    return await repository.getAlerts();
  }
}
