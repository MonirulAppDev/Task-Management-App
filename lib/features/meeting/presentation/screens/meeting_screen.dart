import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';

import '../../../../core/widgets/primary_textfield.dart';
import '../../../../core/widgets/primary_button.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../widgets/meeting_list.dart';
import '../widgets/meeting_filter_tabs.dart';

@RoutePage()
class MeetingScreen extends StatelessWidget {
  const MeetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PrimaryScaffold(
      appBar: PrimaryAppbar(
        title: Text(
          'Meetings',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: context.isDarkMode ? Colors.white : const Color(0xFF0A3622),
          ),
        ),
        onNotificationPressed: () => context.showInfo('No new notifications'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 54,
                    child: PrimaryTextField(
                      hint: 'Search meetings...',
                      leading: Icon(
                        Icons.search,
                        color: context.isDarkMode
                            ? Colors.white54
                            : Colors.grey[400],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                PrimaryButton(
                  text: '',
                  icon: FontAwesomeIcons.video,
                  width: 54,
                  height: 54,
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            const MeetingFilterTabs(),
            const SizedBox(height: 24),
            const Expanded(child: MeetingList()),
          ],
        ),
      ),
    );
  }
}
