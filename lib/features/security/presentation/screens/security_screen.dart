import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';

@RoutePage()
class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PrimaryScaffold(
      appBar: PrimaryAppbar(
        title: Text(
          'Security',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: context.isDarkMode ? Colors.white : const Color(0xFF0A3622),
          ),
        ),
        onNotificationPressed: () => context.showInfo('No new notifications'),
      ),
      body: const Center(child: Text('Security Screen')),
    );
  }
}
