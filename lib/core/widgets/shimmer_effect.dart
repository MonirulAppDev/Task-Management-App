import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_colors.dart';

class ShimmerEffect extends StatelessWidget {
  const ShimmerEffect({
    super.key,
    this.height,
    this.width,
    this.shimmerColor,
    this.backgroundColor,
    this.borderRadius,
    this.child,
  });

  final double? height;
  final double? width;
  final Color? shimmerColor;
  final Color? backgroundColor;
  final double? borderRadius;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.all(
        Radius.circular(borderRadius ?? 10),
      ),
      child: SizedBox(
        height: height ?? 20,
        width: width ?? 200,
        child: Shimmer.fromColors(
          baseColor: backgroundColor ?? AppColors.tertiaryDark,
          highlightColor: shimmerColor ?? AppColors.gradientStart,
          child: child ?? const SizedBox(),
        ),
      ),
    );
  }
}
