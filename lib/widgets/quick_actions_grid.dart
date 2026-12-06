import 'package:material_ui/material_ui.dart';

import 'quick_action_card.dart';

class QuickActionsGrid extends StatefulWidget {
  const QuickActionsGrid({super.key});

  @override
  State<QuickActionsGrid> createState() => _QuickActionsGridState();
}

class _QuickActionsGridState extends State<QuickActionsGrid> {
  int? _selectedIndex;

  static const List<_QuickActionData> _actions = [
    _QuickActionData(
      icon: Icons.calendar_month_rounded,
      label: 'Schedule',
      color: Color(0xFF6C5CE7),
    ),
    _QuickActionData(
      icon: Icons.local_library_rounded,
      label: 'Library',
      color: Color(0xFFF39C12),
    ),
    _QuickActionData(
      icon: Icons.school_rounded,
      label: 'Grades',
      color: Color(0xFF27AE60),
    ),
    _QuickActionData(
      icon: Icons.chat_bubble_rounded,
      label: 'Messages',
      color: Color(0xFF2980B9),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        for (int index = 0; index < _actions.length; index++)
          QuickActionCard(
            icon: _actions[index].icon,
            label: _actions[index].label,
            color: _actions[index].color,
            isSelected: _selectedIndex == index,
            onTap: () => setState(() => _selectedIndex = index),
          ),
      ],
    );
  }
}

class _QuickActionData {
  const _QuickActionData({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;
}
