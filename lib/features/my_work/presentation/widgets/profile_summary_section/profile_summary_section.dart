import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../../providers/my_work_notifier.dart';
import 'profile_avatar.dart';
import 'profile_info.dart';
import 'completion_progress.dart';

class ProfileSummarySection extends ConsumerWidget {
  const ProfileSummarySection({super.key});

  String _getInitials(String name) {
    if (name.trim().isEmpty) return 'SD';
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.length > 1) {
      return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final myWorkState = ref.watch(myWorkProvider);
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark 
            ? [
                const Color(0xFF1E2422),
                const Color(0xFF1A201E),
              ]
            : [
                const Color(0xFFE8F6F3), // Light mint
                const Color(0xFFD4EFE1), // Light green
              ],
        ),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.white.withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
      child: myWorkState.profileSummary.when(
        data: (profile) => Column(
          children: [
            ProfileAvatar(initials: _getInitials(profile.name)),
            const SizedBox(height: 24),
            ProfileInfo(
              name: profile.name,
              role: profile.role,
              email: profile.email,
            ),
            const SizedBox(height: 48),
            CompletionProgress(percentage: profile.completionPercentage),
          ],
        ),
        loading: () => const Center(
          child: Padding(
            padding: EdgeInsets.all(24.0),
            child: CircularProgressIndicator(),
          ),
        ),
        error: (error, stack) => Center(
          child: Text('Error loading profile: $error'),
        ),
      ),
    );
  }
}
