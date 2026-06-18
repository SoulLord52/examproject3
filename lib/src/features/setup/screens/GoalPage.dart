import 'package:exam_project3/src/features/setup/widget/SardorKekirdi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../../../core/widget/AppButton.dart';
import '../cubit/SetUpCubit.dart';
import '../widget/GoalWidget.dart';
import '../widget/SetUpGlobalState.dart';

class GoalScreen extends StatelessWidget {
  const GoalScreen({
    super.key,
    required this.onContinue,
    required this.buttonText,
  });

  final VoidCallback onContinue;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const ChetkiOvozLekin(
          margin: true,
          isColor: false,
          title: 'What Is Your Goal?',
          description: Constants.goalDescription,
        ),
        const SizedBox(height: Constants.contentSpacing),
        Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Container(
                width: double.infinity,
                color: AppColors.instance.purpleAccent,
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                child: GoalWidget(
                  onChanged: (selectedGoal) {
                    context.read<SetupCubit>().selectGoal(selectedGoal);
                  },
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: AppButton(text: buttonText, onTap: onContinue),
        ),
      ],
    );
  }
}
