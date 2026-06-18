import 'package:exam_project3/src/features/setup/widget/SardorKekirdi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widget/AppButton.dart';
import '../cubit/SetUpCubit.dart';
import '../widget/ChooseHeightWidget.dart';
import '../widget/SetUpGlobalState.dart';

class HeightScreen extends StatefulWidget {
  const HeightScreen({
    super.key,
    required this.onContinue,
    required this.buttonText,
  });

  final VoidCallback onContinue;
  final String buttonText;

  @override
  State<HeightScreen> createState() => HeightScreenState();
}

class HeightScreenState extends State<HeightScreen> {
  @override
  Widget build(BuildContext context) {
    final height = context.select((SetupCubit cubit) => cubit.state.height);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChetkiOvozLekin(
          margin: true,
          isColor: false,
          title: 'What Is Your Height?',
          description: Constants.heightDescription,
        ),
        Expanded(
          child: HeightPickerWidget(
            initialHeight: height ?? 160,
            onChanged: (selectedHeight) {
              context.read<SetupCubit>().selectHeight(
                selectedHeight.toDouble(),
              );
            },
          ),
        ),
        Center(
          child: AppButton(text: widget.buttonText, onTap: widget.onContinue),
        ),
      ],
    );
  }
}
