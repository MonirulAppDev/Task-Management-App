import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData? icon;
  final Color? color;
  final Color? textColor;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
    this.icon,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    // Base glass effect or solid color
    final backgroundColor = color ?? (isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white.withValues(alpha: 0.7));
    
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.white.withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      title.toUpperCase(),
                      style: context.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: textColor?.withValues(alpha: 0.6) ?? (isDark ? Colors.white60 : Colors.black54),
                        letterSpacing: 0.5,
                        fontSize: 10,
                      ),
                    ),
                  ),
                  if (icon != null)
                    Icon(
                      icon,
                      size: 18,
                      color: textColor?.withValues(alpha: 0.5) ?? (isDark ? Colors.white38 : Colors.black38),
                    ),
                ],
              ),
              const Spacer(),
              Text(
                value,
                style: context.textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: textColor ?? (isDark ? Colors.white : const Color(0xFF2D3436)),
                  fontFamily: 'serif', // Trying for the look in the image
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: context.textTheme.bodySmall?.copyWith(
                  color: textColor?.withValues(alpha: 0.6) ?? (isDark ? Colors.white38 : Colors.black54),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
