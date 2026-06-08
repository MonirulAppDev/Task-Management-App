import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../attendance/presentation/screens/attendance_screen.dart';
import '../../../dashboard/presentation/screens/dashboard_screen.dart';
import '../../../meeting/presentation/screens/meeting_screen.dart';
import '../../../my_work/presentation/screens/my_work_screen.dart';
import '../../../projects/presentation/screens/projects_screen.dart';
import '../providers/main_nav_provider.dart';

@RoutePage()
class ControllerScreen extends ConsumerStatefulWidget {
  const ControllerScreen({super.key});

  @override
  ConsumerState<ControllerScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<ControllerScreen> {
  late PersistentTabController _navController;

  @override
  void initState() {
    super.initState();
    final initialIndex = ref.read(mainNavProvider);
    _navController = PersistentTabController(initialIndex: initialIndex);

    _navController.addListener(() {
      if (_navController.index != ref.read(mainNavProvider)) {
        ref.read(mainNavProvider.notifier).setIndex(_navController.index);
      }
    });
  }

  @override
  void dispose() {
    _navController.dispose();
    super.dispose();
  }

  List<PersistentTabConfig> _tabs() {
    final textTheme = context.textTheme;
    final isDark = context.isDarkMode;

    // Active color: Project's forestGreen
    // Inactive color: Grey to match the image
    const activeColor = AppColors.forestGreen;
    final inactiveColor = isDark ? Colors.grey.shade600 : Colors.grey.shade500;

    return [
      PersistentTabConfig(
        screen: const DashboardScreen(),
        item: ItemConfig(
          icon: const FaIcon(FontAwesomeIcons.cube),
          title: 'Dashboard',
          activeForegroundColor: activeColor,
          inactiveForegroundColor: inactiveColor,
          textStyle: textTheme.labelSmall!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: const MyWorkScreen(),
        item: ItemConfig(
          icon: const FaIcon(FontAwesomeIcons.briefcase),
          title: 'My Work',
          activeForegroundColor: activeColor,
          inactiveForegroundColor: inactiveColor,
          textStyle: textTheme.labelSmall!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: const AttendanceScreen(),
        item: ItemConfig(
          icon: const Center(
            child: FaIcon(
              FontAwesomeIcons.fingerprint,
              color: AppColors.gradientStart,
            ),
          ),
          title: 'Attendance',
          activeForegroundColor: activeColor,
          inactiveForegroundColor: inactiveColor,
          textStyle: textTheme.labelSmall!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: const ProjectsScreen(),
        item: ItemConfig(
          icon: const FaIcon(FontAwesomeIcons.city),
          title: 'Projects',
          activeForegroundColor: activeColor,
          inactiveForegroundColor: inactiveColor,
          textStyle: textTheme.labelSmall!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      PersistentTabConfig(
        screen: const MeetingScreen(),
        item: ItemConfig(
          icon: const FaIcon(FontAwesomeIcons.video),
          title: 'Meeting',
          activeForegroundColor: activeColor,
          inactiveForegroundColor: inactiveColor,
          textStyle: textTheme.labelSmall!.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final navBarTabs = _tabs();

    ref.listen(mainNavProvider, (_, next) {
      if (_navController.index != next) {
        _navController.jumpToTab(next);
      }
    });

    return PersistentTabView(
      controller: _navController,
      tabs: navBarTabs,
      avoidBottomPadding: true,
      navBarBuilder: (navBarConfig) => Style15BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: isDark ? const Color(0xFF141414) : Colors.white,
        ),
        middleItemSize: 50,
        height: 70,
      ),
    );
  }
}
