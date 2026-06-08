import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';

import '../widgets/attendance_action_card.dart';
import '../widgets/attendance_holiday_card.dart';

@RoutePage()
class AttendanceScreen extends ConsumerWidget {
  const AttendanceScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider.select((value) => value.user));
    final isDark = context.isDarkMode;

    return PrimaryScaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : const Color(0xFFF5F7FA), // Soft background color matching image
      appBar: PrimaryAppbar(
        user: user.value,
        onNotificationPressed: () => context.showInfo('No new notifications'),
        onProfilePressed: () => context.router.push(const ProfileRoute()),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.only(left: 16, right: 16, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AttendanceHolidayCard(),
            AttendanceActionCard(),
          ],
        ),
      ),
    );
  }
}
