import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:threateye/config/router/route_names.dart';
import '../../data/repositories/alerts_repository_impl.dart';
import '../../domain/usecases/get_alerts_usecase.dart';
import '../manager/alerts_cubit.dart';
import '../manager/alerts_state.dart';

class AlertsPage extends StatelessWidget {
  const AlertsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AlertsCubit(
        getAlertsUseCase: GetAlertsUseCase(AlertsRepositoryImpl()),
      )..loadAlerts(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Alerts')),
        body: BlocBuilder<AlertsCubit, AlertsState>(
          builder: (context, state) {
            if (state is AlertsLoading) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Loading alerts...'),
                  ],
                ),
              );
            } else if (state is AlertsLoaded) {
              if (state.alerts.isEmpty) {
                return const Center(child: Text('No alerts found.'));
              }
              return ListView.builder(
                itemCount: state.alerts.length,
                itemBuilder: (context, index) {
                  final alert = state.alerts[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          RouteNames.alertDetail,
                          arguments: alert,
                        );
                      },
                      leading: const Icon(Icons.warning_amber_rounded),
                      title: Text(alert.attackType),
                      subtitle: Text(
                        'From: ${alert.sourceIp}  •  ${alert.time}',
                      ),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            alert.severity,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: _severityColor(alert.severity),
                            ),
                          ),
                          Text(
                            alert.status,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (state is AlertsError) {
              return const Center(
                child: Text('Something went wrong. Please try again.'),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Color _severityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return Colors.red;
      case 'high':
        return Colors.orange;
      case 'medium':
        return Colors.amber;
      default:
        return Colors.green;
    }
  }
}
