import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

enum PosterCategory {
  fireSafety,
  electrical,
  ergonomics,
  emergencyExit,
  firstAid,
  mandatory,
}

extension PosterCategoryExt on PosterCategory {
  String get label {
    switch (this) {
      case PosterCategory.fireSafety:
        return 'Fire Safety';
      case PosterCategory.electrical:
        return 'Electrical';
      case PosterCategory.ergonomics:
        return 'Ergonomics';
      case PosterCategory.emergencyExit:
        return 'Emergency Exit';
      case PosterCategory.firstAid:
        return 'First Aid';
      case PosterCategory.mandatory:
        return 'Mandatory';
    }
  }

  IconData get icon {
    switch (this) {
      case PosterCategory.fireSafety:
        return Icons.local_fire_department_rounded;
      case PosterCategory.electrical:
        return Icons.bolt_rounded;
      case PosterCategory.ergonomics:
        return Icons.chair_rounded;
      case PosterCategory.emergencyExit:
        return Icons.exit_to_app_rounded;
      case PosterCategory.firstAid:
        return Icons.medical_services_rounded;
      case PosterCategory.mandatory:
        return Icons.verified_user_rounded;
    }
  }

  Color get accentColor {
    switch (this) {
      case PosterCategory.fireSafety:
        return AppTheme.fireRed;
      case PosterCategory.electrical:
        return AppTheme.warningAmber;
      case PosterCategory.ergonomics:
        return AppTheme.mandatoryBlue;
      case PosterCategory.emergencyExit:
        return AppTheme.safeGreen;
      case PosterCategory.firstAid:
        return AppTheme.safeGreen;
      case PosterCategory.mandatory:
        return AppTheme.mandatoryBlue;
    }
  }
}

enum SafetySignType {
  prohibition,
  warning,
  mandatory,
  safeCondition,
  fireEquipment,
}

extension SafetySignTypeExt on SafetySignType {
  String get label {
    switch (this) {
      case SafetySignType.prohibition:
        return 'Prohibition';
      case SafetySignType.warning:
        return 'Warning';
      case SafetySignType.mandatory:
        return 'Mandatory';
      case SafetySignType.safeCondition:
        return 'Safe Condition';
      case SafetySignType.fireEquipment:
        return 'Fire Equipment';
    }
  }

  String get meaning {
    switch (this) {
      case SafetySignType.prohibition:
        return 'Red circle with slash — action is strictly prohibited.';
      case SafetySignType.warning:
        return 'Yellow triangle — caution, potential hazard ahead.';
      case SafetySignType.mandatory:
        return 'Blue circle — required action or protective rule.';
      case SafetySignType.safeCondition:
        return 'Green square — emergency route, exit, or safety aid.';
      case SafetySignType.fireEquipment:
        return 'Red square — location of firefighting equipment.';
    }
  }

  Color get color {
    switch (this) {
      case SafetySignType.prohibition:
        return AppTheme.prohibitionRed;
      case SafetySignType.warning:
        return AppTheme.warningAmber;
      case SafetySignType.mandatory:
        return AppTheme.mandatoryBlue;
      case SafetySignType.safeCondition:
        return AppTheme.safeGreen;
      case SafetySignType.fireEquipment:
        return AppTheme.fireRed;
    }
  }
}

class SafetyPoster {
  const SafetyPoster({
    required this.id,
    required this.title,
    required this.category,
    required this.signType,
    required this.summary,
    required this.description,
    required this.actionSteps,
    required this.officeLocationExample,
    required this.icon,
    this.assetPath,
  });

  final String id;
  final String title;
  final PosterCategory category;
  final SafetySignType signType;
  final String summary;
  final String description;
  final List<String> actionSteps;
  final String officeLocationExample;
  final IconData icon;
  final String? assetPath;
}
