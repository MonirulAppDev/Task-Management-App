import 'package:auto_route/auto_route.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/controller/presentation/screens/controller_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/my_work/presentation/screens/my_work_screen.dart';
import '../../features/security/presentation/screens/security_screen.dart';
import '../../features/meeting/presentation/screens/meeting_screen.dart';
import '../../features/attendance/presentation/screens/attendance_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/projects/presentation/screens/project_details_screen.dart';
import '../../features/projects/presentation/screens/projects_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen|Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(path: '/', page: SplashRoute.page, initial: true),
    AutoRoute(path: '/login', page: LoginRoute.page),
    AutoRoute(path: '/controller', page: ControllerRoute.page),
    AutoRoute(path: '/dashboard', page: DashboardRoute.page),
    AutoRoute(path: '/my-work', page: MyWorkRoute.page),
    AutoRoute(path: '/security', page: SecurityRoute.page),
    AutoRoute(path: '/meeting', page: MeetingRoute.page),
    AutoRoute(path: '/attendance', page: AttendanceRoute.page),
    AutoRoute(path: '/profile', page: ProfileRoute.page),
    AutoRoute(path: '/project-details', page: ProjectDetailsRoute.page),
  ];
}
