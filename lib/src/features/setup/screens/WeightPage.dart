import 'package:exam_project3/src/features/setup/widget/SardorKekirdi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/widget/AppButton.dart';
import '../cubit/SetUpCubit.dart';
import '../widget/ChooseWeightWidget.dart';
import '../widget/SetUpGlobalState.dart';

class WeightScreen extends StatefulWidget {
  const WeightScreen({
    super.key,
    required this.onContinue,
    required this.buttonText,
  });

  final VoidCallback onContinue;
  final String buttonText;

  @override
  State<WeightScreen> createState() => WeightScreenState();
}

class WeightScreenState extends State<WeightScreen> {
  @override
  Widget build(BuildContext context) {
    final weight = context.select((SetupCubit cubit) => cubit.state.weight);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChetkiOvozLekin(
          margin: true,
          isColor: false,
          title: 'What Is Your Weight?',
          description: Constants.weightDescription,
        ),
        SizedBox(height: Constants.contentSpacing),
        SizedBox(height: 20),

        WeightPicker(
          initialWeight: weight ?? 65,
          onChanged: (selectedweight) {
            context.read<SetupCubit>().selectWeight(selectedweight.toDouble());
          },
        ),
        Spacer(),
        Center(child: AppButton(text: widget.buttonText, onTap: widget.onContinue)),
        SizedBox(height: Constants.sectionSpacing),
      ],
    );
  }
}
