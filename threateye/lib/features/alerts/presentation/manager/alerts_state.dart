import 'package:threateye/features/alerts/domain/entities/attack_alert_entity.dart';

abstract class AlertsState {}

class AlertsInitial extends AlertsState {}

class AlertsLoading extends AlertsState {}

class AlertsLoaded extends AlertsState {
  final List<AttackAlertEntity> alerts;

  AlertsLoaded(this.alerts);
}

class AlertsError extends AlertsState {
  final String message;

  AlertsError(this.message);
}
