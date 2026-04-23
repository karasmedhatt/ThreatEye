import 'package:flutter/material.dart';
import 'package:threateye/config/router/route_names.dart';
import '../../domain/entities/attack_alert_entity.dart';

class AlertDetailPage extends StatelessWidget {
  const AlertDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final alert =
        ModalRoute.of(context)!.settings.arguments as AttackAlertEntity;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Alert Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow(context, icon: Icons.security, label: 'Attack Type', value: alert.attackType),
            const Divider(),
            _buildDetailRow(context, icon: Icons.warning_amber_rounded, label: 'Severity', value: alert.severity),
            const Divider(),
            _buildDetailRow(context, icon: Icons.info_outline, label: 'Status', value: alert.status),
            const Divider(),
            _buildDetailRow(context, icon: Icons.access_time, label: 'Time', value: alert.time),
            const Divider(),
            _buildDetailRow(context, icon: Icons.location_on_outlined, label: 'Source IP', value: alert.sourceIp),
            const Divider(),
            _buildDetailRow(context, icon: Icons.fingerprint, label: 'ID', value: alert.id),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                final prompt =
                    'Explain this ${alert.attackType} attack from IP ${alert.sourceIp} '
                    'with severity "${alert.severity}" and suggest mitigation steps.';
                Navigator.pushNamed(
                  context,
                  RouteNames.chatbot,
                  arguments: prompt,
                );
              },
              icon: const Icon(Icons.smart_toy_outlined),
              label: const Text('Ask AI about this Alert'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
