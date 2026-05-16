import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../domain/entities/attack_alert_entity.dart';

class AlertDetailPage extends StatefulWidget {
  const AlertDetailPage({super.key});

  @override
  State<AlertDetailPage> createState() => _AlertDetailPageState();
}

class _AlertDetailPageState extends State<AlertDetailPage> {
  String _incidentStatus = 'Active';

  // ─── Colours ────────────────────────────────────────────────────
  Color _severityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return const Color(0xFFEF4444);
      case 'high':
        return const Color(0xFFF97316);
      case 'medium':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF22C55E);
    }
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return const Color(0xFFEF4444);
      case 'investigating':
        return const Color(0xFFF97316);
      case 'resolved':
        return const Color(0xFF22C55E);
      default:
        return Colors.blueGrey;
    }
  }

  IconData _severityIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return Icons.local_fire_department_rounded;
      case 'high':
        return Icons.warning_amber_rounded;
      case 'medium':
        return Icons.info_outline_rounded;
      default:
        return Icons.check_circle_outline_rounded;
    }
  }

  // ─── Response actions ────────────────────────────────────────────
  List<Map<String, dynamic>> _responseActions(String attackType) {
    final type = attackType.toLowerCase();
    if (type.contains('brute force') || type.contains('bruteforce')) {
      return [
        {'icon': Icons.block_rounded, 'label': 'Block source IP'},
        {'icon': Icons.vpn_key_rounded, 'label': 'Reset affected credentials'},
        {'icon': Icons.verified_user_rounded, 'label': 'Enable MFA'},
        {'icon': Icons.manage_search_rounded, 'label': 'Monitor authentication logs'},
      ];
    } else if (type.contains('malware') || type.contains('ransomware')) {
      return [
        {'icon': Icons.device_unknown_rounded, 'label': 'Isolate infected device'},
        {'icon': Icons.bug_report_rounded, 'label': 'Run antivirus scan'},
        {'icon': Icons.wifi_off_rounded, 'label': 'Disconnect from network'},
        {'icon': Icons.list_alt_rounded, 'label': 'Review suspicious processes'},
      ];
    } else if (type.contains('ddos') || type.contains('dos')) {
      return [
        {'icon': Icons.speed_rounded, 'label': 'Enable rate limiting'},
        {'icon': Icons.traffic_rounded, 'label': 'Block malicious traffic'},
        {'icon': Icons.shield_rounded, 'label': 'Activate firewall protection'},
        {'icon': Icons.bar_chart_rounded, 'label': 'Monitor bandwidth usage'},
      ];
    } else if (type.contains('phishing') || type.contains('social engineering')) {
      return [
        {'icon': Icons.campaign_rounded, 'label': 'Warn affected users'},
        {'icon': Icons.lock_reset_rounded, 'label': 'Reset compromised passwords'},
        {'icon': Icons.attach_email_rounded, 'label': 'Scan email attachments'},
        {'icon': Icons.email_rounded, 'label': 'Review email gateway logs'},
      ];
    } else {
      return [
        {'icon': Icons.find_in_page_rounded, 'label': 'Investigate logs'},
        {'icon': Icons.monitor_heart_rounded, 'label': 'Monitor network activity'},
        {'icon': Icons.escalator_warning_rounded, 'label': 'Escalate to SOC analyst'},
      ];
    }
  }

  // ─── SnackBar ────────────────────────────────────────────────────
  void _showSnackBar(BuildContext ctx, String message, Color color, IconData icon) {
    ScaffoldMessenger.of(ctx).clearSnackBars();
    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(
        content: Row(children: [
          Icon(icon, color: Colors.white, size: 18),
          const SizedBox(width: 10),
          Text(message, style: const TextStyle(fontWeight: FontWeight.w500)),
        ]),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // ─── Section label ───────────────────────────────────────────────
  Widget _sectionLabel(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(children: [
        Icon(icon, size: 15, color: Colors.blueAccent),
        const SizedBox(width: 6),
        Text(
          title.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: Colors.blueAccent,
            letterSpacing: 1.1,
          ),
        ),
      ]),
    );
  }

  // ─── Hero header ─────────────────────────────────────────────────
  Widget _buildHeroHeader(AttackAlertEntity alert, Color severityColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            severityColor.withValues(alpha: 0.18),
            severityColor.withValues(alpha: 0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: severityColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: severityColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(_severityIcon(alert.severity), color: severityColor, size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      alert.attackType,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      alert.time,
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                    ),
                  ],
                ),
              ),
              // Severity badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                decoration: BoxDecoration(
                  color: severityColor,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  alert.severity.toUpperCase(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Divider line
          Divider(color: severityColor.withValues(alpha: 0.2), height: 1),
          const SizedBox(height: 14),
          // Meta row
          Row(
            children: [
              _metaChip(Icons.location_on_rounded, alert.sourceIp),
              const SizedBox(width: 10),
              _metaChip(Icons.fingerprint_rounded, alert.id),
            ],
          ),
        ],
      ),
    );
  }

  Widget _metaChip(IconData icon, String label) {
    return Row(children: [
      Icon(icon, size: 14, color: Colors.grey),
      const SizedBox(width: 4),
      Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
    ]);
  }

  // ─── Detail rows card ────────────────────────────────────────────
  Widget _buildDetailsCard(AttackAlertEntity alert, Color severityColor) {
    final rows = [
      {'icon': Icons.security_rounded, 'label': 'Attack Type', 'value': alert.attackType},
      {'icon': Icons.access_time_rounded, 'label': 'Detected At', 'value': alert.time},
      {'icon': Icons.language_rounded, 'label': 'Source IP', 'value': alert.sourceIp},
      {'icon': Icons.fingerprint_rounded, 'label': 'Alert ID', 'value': alert.id},
      {'icon': Icons.info_outline_rounded, 'label': 'Status', 'value': alert.status},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(Icons.list_alt_rounded, 'Alert Details'),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Column(
            children: List.generate(rows.length, (i) {
              final row = rows[i];
              final isLast = i == rows.length - 1;
              return Column(
                children: [
                  InkWell(
                    onLongPress: () {
                      Clipboard.setData(ClipboardData(text: row['value'] as String));
                      _showSnackBar(
                        context,
                        'Copied to clipboard',
                        Colors.blueGrey,
                        Icons.copy_rounded,
                      );
                    },
                    borderRadius: BorderRadius.vertical(
                      top: i == 0 ? const Radius.circular(14) : Radius.zero,
                      bottom: isLast ? const Radius.circular(14) : Radius.zero,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                      child: Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: severityColor.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              row['icon'] as IconData,
                              size: 17,
                              color: severityColor.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  row['label'] as String,
                                  style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  row['value'] as String,
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                          Icon(Icons.copy_rounded, size: 14, color: Colors.grey.shade400),
                        ],
                      ),
                    ),
                  ),
                  if (!isLast) const Divider(height: 1, indent: 16, endIndent: 16),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }

  // ─── Incident status card ────────────────────────────────────────
  Widget _buildIncidentStatusCard() {
    const statuses = ['Active', 'Investigating', 'Resolved'];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(Icons.flag_rounded, 'Incident Status'),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: statuses.map((s) {
                final isSelected = _incidentStatus == s;
                final color = _statusColor(s);
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _incidentStatus = s),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: isSelected ? color : color.withValues(alpha: 0.06),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSelected ? color : color.withValues(alpha: 0.2),
                          width: 1,
                        ),
                      ),
                      child: Column(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.white : color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            s,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: isSelected ? Colors.white : color,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Recommended response ────────────────────────────────────────
  Widget _buildRecommendedResponse(String attackType) {
    final actions = _responseActions(attackType);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(Icons.shield_rounded, 'Recommended Response'),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: actions.length,
            separatorBuilder: (_, __) =>
                const Divider(height: 1, indent: 62, endIndent: 16),
            itemBuilder: (context, index) {
              final action = actions[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: Colors.blueAccent.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        action['icon'] as IconData,
                        size: 19,
                        color: Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        action['label'] as String,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded, size: 18, color: Colors.grey),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ─── Quick actions ───────────────────────────────────────────────
  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionLabel(Icons.touch_app_rounded, 'Analyst Quick Actions'),
        Row(
          children: [
            Expanded(
              child: _QuickActionButton(
                label: 'Mark Resolved',
                icon: Icons.check_circle_rounded,
                color: const Color(0xFF22C55E),
                onTap: () {
                  setState(() => _incidentStatus = 'Resolved');
                  _showSnackBar(context, 'Alert marked as resolved.',
                      const Color(0xFF22C55E), Icons.check_circle_rounded);
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionButton(
                label: 'Escalate',
                icon: Icons.arrow_circle_up_rounded,
                color: const Color(0xFFF97316),
                onTap: () {
                  setState(() => _incidentStatus = 'Investigating');
                  _showSnackBar(context, 'Alert escalated to SOC team.',
                      const Color(0xFFF97316), Icons.arrow_circle_up_rounded);
                },
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionButton(
                label: 'Ignore',
                icon: Icons.do_not_disturb_rounded,
                color: Colors.blueGrey,
                onTap: () => _showSnackBar(context, 'Alert suppressed.',
                    Colors.blueGrey, Icons.do_not_disturb_rounded),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ─── BUILD ───────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args == null || args is! AttackAlertEntity) {
      return Scaffold(
        appBar: AppBar(title: const Text('Alert Details')),
        body: const Center(child: Text('Alert not found.')),
      );
    }
    final alert = args;
    final severityColor = _severityColor(alert.severity);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Alert Details',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        leading: BackButton(onPressed: () => Navigator.pop(context)),
        // Tint the AppBar surface subtly with the severity colour
        backgroundColor: severityColor.withValues(alpha: 0.05),
        surfaceTintColor: severityColor,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(
            height: 2,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [severityColor, severityColor.withValues(alpha: 0)],
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero header
            _buildHeroHeader(alert, severityColor),
            const SizedBox(height: 24),

            // 2. Detail rows
            _buildDetailsCard(alert, severityColor),
            const SizedBox(height: 24),

            // 3. Incident status
            _buildIncidentStatusCard(),
            const SizedBox(height: 24),

            // 4. Recommended response
            _buildRecommendedResponse(alert.attackType),
            const SizedBox(height: 24),

            // 5. Quick actions
            _buildQuickActions(),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Quick Action Button widget
// ─────────────────────────────────────────────────────────────────────────────
class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color.withValues(alpha: 0.35)),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(height: 7),
              Text(
                label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
