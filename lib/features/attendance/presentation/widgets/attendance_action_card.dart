import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/extensions/context_extensions.dart';
import 'working_hours_gauge.dart';

class AttendanceActionCard extends StatefulWidget {
  const AttendanceActionCard({super.key});

  @override
  State<AttendanceActionCard> createState() => _AttendanceActionCardState();
}

class _AttendanceActionCardState extends State<AttendanceActionCard> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _now = DateTime.now();
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final timeFormat = DateFormat('h:mm a');
    final dateFormat = DateFormat('d MMM yyyy');
    
    // For the UI presentation, we will hardcode the clock in/out times 
    // and fake a current working duration.
    final clockInTime = DateTime(_now.year, _now.month, _now.day, 9, 0); // 9:00 AM
    final duration = _now.difference(clockInTime);
    final hours = duration.inHours.abs().toString().padLeft(1, '0');
    final minutes = (duration.inMinutes.abs() % 60).toString().padLeft(2, '0');
    final seconds = (duration.inSeconds.abs() % 60).toString().padLeft(2, '0');
    
    // Calculate progress based on a 9 hour workday (9am to 6pm)
    const totalSecondsInWorkday = 9 * 3600;
    final workedSeconds = duration.inSeconds;
    final progress = (workedSeconds / totalSecondsInWorkday).clamp(0.0, 1.0);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          // Top Row: Time and Date
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Time',
                    style: TextStyle(
                      color: isDark ? Colors.white54 : Colors.black54,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    timeFormat.format(_now).toLowerCase(),
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text(
                    'Date',
                    style: TextStyle(
                      color: Color(0xFFF08080), // Soft red/pink
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dateFormat.format(_now),
                    style: TextStyle(
                      color: isDark ? Colors.white : Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          Divider(color: isDark ? Colors.white12 : Colors.grey.shade100, thickness: 2),
          const SizedBox(height: 32),
          
          // Center Gauge
          WorkingHoursGauge(
            progress: progress,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$hours:$minutes:$seconds',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.w500,
                    letterSpacing: -1,
                    color: isDark ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Working Hours',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white54 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 48),
          
          // Bottom Row: Clock In and Out
          Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Clock In',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white54 : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '09:00 AM',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: isDark ? Colors.white12 : Colors.grey.shade200,
              ),
              Expanded(
                child: Column(
                  children: [
                    Text(
                      'Clock Out',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white54 : Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '06:20 PM',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 32),
          
          // Action Button
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () {
                // Handle check in / out
              },
              icon: const Icon(Icons.download_rounded, color: Colors.white, size: 20),
              label: const Text(
                'Check in',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF139C24), // Vibrant green
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
