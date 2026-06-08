import 'package:flutter/material.dart';
import '../../../domain/entities/team_avatar_entity.dart';

class ProjectTeamAvatars extends StatelessWidget {
  final List<TeamAvatarEntity> teamAvatars;

  const ProjectTeamAvatars({
    super.key,
    required this.teamAvatars,
  });

  Color _getColor(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return Color(int.parse(hexColor, radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: teamAvatars.asMap().entries.map((entry) {
        final index = entry.key;
        final avatar = entry.value;
        return Align(
          widthFactor: index == 0 ? 1.0 : 0.7,
          child: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: _getColor(avatar.color),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2.5),
            ),
            alignment: Alignment.center,
            child: Text(
              avatar.initials,
              style: TextStyle(
                color: avatar.textColor != null ? _getColor(avatar.textColor!) : Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
