import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../features/auth/domain/entities/user_entity.dart';
import '../extensions/context_extensions.dart';
import '../theme/app_colors.dart';

class PrimaryAppbar extends StatelessWidget implements PreferredSizeWidget {
  final UserEntity? user;
  final VoidCallback? onNotificationPressed;
  final VoidCallback? onProfilePressed;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final double? height;
  final Widget? title;
  final bool centerTitle;

  const PrimaryAppbar({
    super.key,
    this.user,
    this.onNotificationPressed,
    this.onProfilePressed,
    this.actions,
    this.backgroundColor,
    this.height,
    this.title,
    this.centerTitle = false,
  });

  String get _initials {
    if (user == null || user!.name.trim().isEmpty) return 'SD';
    final parts = user!.name.trim().split(RegExp(r'\s+'));
    if (parts.length > 1) {
      return (parts[0][0] + parts[parts.length - 1][0]).toUpperCase();
    }
    return parts[0][0].toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final toolbarHeight = height ?? kToolbarHeight + 20;

    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 20,
      toolbarHeight: toolbarHeight,
      centerTitle: centerTitle,
      title:
          title ??
          GestureDetector(
            onTap: onProfilePressed,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDark ? Colors.white10 : Colors.black12,
                      width: 1,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.forestGreen,
                    child: Text(
                      _initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      user?.name ?? 'Guest User',
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: isDark ? Colors.white : AppColors.deepCharcoal,
                        height: 1.1,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user?.role ?? 'Role Not Set',
                      style: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white38 : Colors.black38,
                        height: 1.1,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
      actions: [
        IconButton(
          onPressed: onNotificationPressed ?? () {},
          icon: Badge(
            smallSize: 8,
            backgroundColor: AppColors.error,
            child: FaIcon(
              FontAwesomeIcons.solidBell,
              size: 18,
              color: isDark ? Colors.white70 : AppColors.deepCharcoal,
            ),
          ),
        ),
        if (actions != null) ...actions!,
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height ?? kToolbarHeight + 20);
}
