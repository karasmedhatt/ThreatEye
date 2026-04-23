class AttackAlertEntity {
  final String id;
  final String attackType;
  final String severity;
  final String status;
  final String time;
  final String sourceIp;

  AttackAlertEntity({
    required this.id,
    required this.attackType,
    required this.severity,
    required this.status,
    required this.time,
    required this.sourceIp,
  });
}
