import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppColors.dart';

enum GoalType { loseWeight, maintainWeight, gainMuscle, improveFitness }

class GoalModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final GoalType type;

  const GoalModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.type,
  });
}

class GoalWidget extends StatefulWidget {
  final ValueChanged<GoalType> onChanged;

  const GoalWidget({super.key, required this.onChanged});

  @override
  State<GoalWidget> createState() => _GoalWidgetState();
}

class _GoalWidgetState extends State<GoalWidget> {
  GoalType selectedGoal = GoalType.loseWeight;

  final goals = const [
    GoalModel(
      title: 'Lose Weight',
      subtitle: 'Reduce body fat and improve health',
      icon: CupertinoIcons.flame,
      type: GoalType.loseWeight,
    ),
    GoalModel(
      title: 'Gain Weight',
      subtitle: 'Build strength and muscle',
      icon: Icons.balance_rounded,
      type: GoalType.maintainWeight,
    ),
    GoalModel(
      title: 'Muscle Mass Gain',
      subtitle: 'Gain muscle mass and strength',
      icon: Icons.fitness_center_rounded,
      type: GoalType.gainMuscle,
    ),
    GoalModel(
      title: 'Shape Body',
      subtitle: 'Stay active and healthy',
      icon: Icons.fitness_center_rounded,
      type: GoalType.improveFitness,
    ),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onChanged(selectedGoal);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < goals.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          _buildGoalTile(goals[i]),
        ],
      ],
    );
  }

  Widget _buildGoalTile(GoalModel goal) {
    final selected = selectedGoal == goal.type;

    return GestureDetector(
      onTap: () {
        setState(() => selectedGoal = goal.type);
        widget.onChanged(goal.type);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.instance.white.withValues(alpha: 0.2)
              : AppColors.instance.black.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected
                ? AppColors.instance.golden
                : Colors.white.withValues(alpha: 0.25),
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(goal.icon, color: AppColors.instance.white, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    goal.title,
                    style: GoogleFonts.workSans(
                      color: AppColors.instance.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    goal.subtitle,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.workSans(
                      color: Colors.white.withValues(alpha: 0.75),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(
                Icons.check_circle,
                color: AppColors.instance.golden,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
