import '../../domain/entities/attack_alert_entity.dart';
import '../../domain/repositories/alerts_repository.dart';
import '../models/attack_alert_model.dart';

class AlertsRepositoryImpl implements AlertsRepository {
  @override
  Future<List<AttackAlertEntity>> getAlerts() async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    return [
      AttackAlertModel(
        id: '1',
        attackType: 'DDoS Attack',
        severity: 'Critical',
        status: 'Active',
        time: '10:05 AM',
        sourceIp: '192.168.1.105',
      ),
      AttackAlertModel(
        id: '2',
        attackType: 'Unauthorized Access',
        severity: 'High',
        status: 'Investigating',
        time: '09:30 AM',
        sourceIp: '10.0.0.52',
      ),
      AttackAlertModel(
        id: '3',
        attackType: 'Malware Detected',
        severity: 'Medium',
        status: 'Resolved',
        time: '08:15 AM',
        sourceIp: '172.16.0.8',
      ),
    ];
  }
}
