import '../../domain/entities/attack_alert_entity.dart';

class AttackAlertModel extends AttackAlertEntity {
  AttackAlertModel({
    required super.id,
    required super.attackType,
    required super.severity,
    required super.status,
    required super.time,
    required super.sourceIp,
  });
}
