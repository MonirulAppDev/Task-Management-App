import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../extensions/context_extensions.dart';

class NestedAppbar extends StatelessWidget implements PreferredSizeWidget {
  const NestedAppbar({
    super.key,
    this.height = kToolbarHeight + 30,
    this.title,
    this.actions,
  });

  final double height;
  final String? title;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return AppBar(
      automaticallyImplyLeading: false,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: isDark
              ? Colors.white10
              : Colors.black.withValues(alpha: 0.05),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: isDark ? Colors.white : Colors.black,
              size: 20,
            ),
            onPressed: () => context.router.back(),
          ),
        ),
      ),
      actions: actions,
      title: Text(title ?? ''),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
