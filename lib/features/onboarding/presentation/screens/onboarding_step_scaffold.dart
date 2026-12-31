import 'package:flutter/material.dart';

import '../../../../core/theme/aegis_colors.dart';

/// Shared layout for every onboarding step -- Navigation Spec §11: full-
/// screen, step-progress indicator, no bottom nav visible, one primary
/// button. Every onboarding screen composes this rather than rebuilding
/// the same chrome five times.
class OnboardingStepScaffold extends StatelessWidget {
  const OnboardingStepScaffold({
    required this.stepIndex,
    required this.totalSteps,
    required this.title,
    required this.body,
    required this.primaryLabel,
    required this.onPrimaryPressed,
    super.key,
    this.secondaryLabel,
    this.onSecondaryPressed,
  });

  final int stepIndex;
  final int totalSteps;
  final String title;
  final Widget body;
  final String primaryLabel;
  final VoidCallback onPrimaryPressed;
  final String? secondaryLabel;
  final VoidCallback? onSecondaryPressed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AegisColors.bgBase,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  for (var i = 0; i < totalSteps; i++)
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.only(right: 6),
                        height: 4,
                        decoration: BoxDecoration(
                          color: i <= stepIndex
                              ? AegisColors.violet400
                              : AegisColors.borderSubtle,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 32),
              Text(
                title,
                style: const TextStyle(
                  color: AegisColors.textPrimary,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(child: body),
              if (secondaryLabel != null)
                TextButton(
                  onPressed: onSecondaryPressed,
                  child: Text(secondaryLabel!),
                ),
              ElevatedButton(
                onPressed: onPrimaryPressed,
                child: Text(primaryLabel),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
