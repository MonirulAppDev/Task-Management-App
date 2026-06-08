import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';

class BuildGlassSection extends StatelessWidget {
  const BuildGlassSection({
    super.key,
    required this.child,
    this.color,
    this.padding,
    this.borderRadius,
  });

  final Widget child;
  final Color? color;
  final EdgeInsetsGeometry? padding;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final defaultRadius = BorderRadius.circular(28);
    final appliedRadius = borderRadius ?? defaultRadius;

    return ClipRRect(
      borderRadius: appliedRadius as BorderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: padding ?? const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color:
                color ??
                (isDark
                    ? Colors.white.withValues(alpha: 0.05)
                    : Colors.white.withValues(alpha: 0.5)),
            borderRadius: appliedRadius,
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.white.withValues(alpha: 0.2),
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}
