import 'package:flutter/material.dart';
import '../../core/theme/aegis_colors.dart';

/// StatCard — Design System Spec §5: label + large value + optional colored
/// subtitle + optional trailing child (a mini chart, a trend arrow).
/// Read-only display, no interactive states.
class StatCard extends StatelessWidget {
  const StatCard({
    required this.label,
    required this.value,
    super.key,
    this.subtitle,
    this.subtitleColor,
    this.valueColor,
    this.trailing,
  });

  final String label;
  final String value;
  final String? subtitle;
  final Color? subtitleColor;
  final Color? valueColor;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label.toUpperCase(),
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontFamily: 'JetBrainsMono',
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: valueColor ?? AegisColors.textPrimary,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(
                subtitle!,
                style: TextStyle(
                  fontSize: 13,
                  color: subtitleColor ?? AegisColors.textSecondary,
                ),
              ),
            ],
            if (trailing != null) ...[
              const SizedBox(height: 10),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
