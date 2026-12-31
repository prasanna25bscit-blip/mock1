import 'package:material_ui/material_ui.dart';

import '../models/safety_poster.dart';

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
    final color = signType.color;
    final shape = signType == SafetySignType.mandatory ||
            signType == SafetySignType.prohibition
        ? BoxShape.circle
        : BoxShape.rectangle;

    return Semantics(
      label: '${signType.label} safety sign',
      image: true,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          shape: shape,
          borderRadius: shape == BoxShape.rectangle
              ? BorderRadius.circular(size * 0.24)
              : null,
          border: Border.all(color: color, width: 2),
        ),
        alignment: Alignment.center,
        child: ExcludeSemantics(
          child: Icon(
            icon ?? Icons.shield_rounded,
            color: color,
            size: size * 0.52,
          ),
        ),
      ),
    );
  }
}
