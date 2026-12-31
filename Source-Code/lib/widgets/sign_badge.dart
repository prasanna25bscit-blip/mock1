import 'package:material_ui/material_ui.dart';

import '../models/safety_poster.dart';
import 'glass_icon.dart';

class SignBadge extends StatelessWidget {
  const SignBadge({
    super.key,
    required this.signType,
    this.icon,
    this.size = 48,
  });

  final SafetySignType signType;
  final IconData? icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isCircular = signType == SafetySignType.mandatory ||
        signType == SafetySignType.prohibition;

    return GlassIcon(
      icon: icon ?? Icons.shield_rounded,
      color: signType.color,
      size: size,
      isCircular: isCircular,
      semanticLabel: '${signType.label} safety sign',
    );
  }
}
