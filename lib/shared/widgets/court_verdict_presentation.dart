import 'package:flutter/material.dart';

import '../../core/theme/aegis_colors.dart';
import '../../features/court/domain/entities/court_entities.dart';

/// Single source of truth for how a CourtVerdict is labeled and colored --
/// previously copy-pasted (with one copy incorrectly using `dynamic` and
/// string-matching instead of the actual enum) across CourtListScreen,
/// CourtCaseDetailScreen, and DashboardScreen. All three now call this.
class CourtVerdictPresentation {
  CourtVerdictPresentation._();

  static String label(CourtVerdict verdict) {
    switch (verdict) {
      case CourtVerdict.proven:
        return 'Proven';
      case CourtVerdict.notProven:
        return 'Not Proven';
      case CourtVerdict.inconclusive:
        return 'Inconclusive';
      case CourtVerdict.notSupported:
        return 'Not Supported';
    }
  }

  static Color color(CourtVerdict verdict) {
    switch (verdict) {
      case CourtVerdict.proven:
        return AegisColors.green400;
      case CourtVerdict.notProven:
        return AegisColors.red400;
      case CourtVerdict.inconclusive:
        return AegisColors.amber400;
      case CourtVerdict.notSupported:
        return AegisColors.green400;
    }
  }
}
