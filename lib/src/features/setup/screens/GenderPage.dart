import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../../../core/widget/AppButton.dart';
import '../cubit/SetUpCubit.dart';
import '../widget/ChooseGenderWidget.dart';
import '../widget/PurpleContainerWidget.dart';
import '../widget/SetUpGlobalState.dart';

class GenderScreen extends StatelessWidget {
  const GenderScreen({
    super.key,
    required this.onContinue,
    required this.buttonText,
  });

  final VoidCallback onContinue;
  final String buttonText;

  @override
  Widget build(BuildContext context) {
    final selectedGender = context.select(
          (SetupCubit cubit) => cubit.state.gender,
    );
    return Column(
      children: [
        Text(
          "What's Your Gender",
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.w700,
            fontSize: 25,
            color: AppColors.instance.white,
          ),
        ),
        SizedBox(height: 14),
        PurpleContainer(
          height: 80,
          text:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
        ),
        Spacer(),
        GenderSelector(
          tanlanganGender: selectedGender,
          onChanged: (gender) {
            context.read<SetupCubit>().selectGender(
              gender == "male" ? "male" : 'female',
            );
          },
        ),
        Spacer(),
        AppButton(text: buttonText, onTap: onContinue),
        SizedBox(height: Constants.sectionSpacing),
      ],
    );
  }
}
