import 'package:flutter/material.dart';

class ProfileAvatar extends StatelessWidget {
  final String initials;

  const ProfileAvatar({super.key, required this.initials});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: const Color(0xFF108960), // Green color matching the design
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF108960).withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        initials,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontFamily: 'serif',
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
