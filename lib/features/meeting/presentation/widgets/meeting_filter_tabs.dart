import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';

class MeetingFilterTabs extends StatefulWidget {
  const MeetingFilterTabs({super.key});

  @override
  State<MeetingFilterTabs> createState() => _MeetingFilterTabsState();
}

class _MeetingFilterTabsState extends State<MeetingFilterTabs> {
  final List<String> _filters = [
    'All Meetings',
    'Upcoming',
    'Today',
    'Video Calls',
    'Site Visits',
  ];
  
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    
    return SizedBox(
      height: 36,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(
                left: index == 0 ? 0 : 8,
                right: index == _filters.length - 1 ? 24 : 0,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF0A3622)
                    : (isDark ? Colors.white12 : Colors.grey[100]),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF0A3622)
                      : (isDark ? Colors.white12 : Colors.grey[200]!),
                ),
              ),
              child: Center(
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    color: isSelected
                        ? Colors.white
                        : (isDark ? Colors.white70 : Colors.grey[700]),
                    fontSize: 13,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
