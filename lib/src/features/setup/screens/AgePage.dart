import 'package:exam_project3/src/features/setup/widget/SardorKekirdi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../../../core/widget/AppButton.dart';
import '../cubit/SetUpCubit.dart';
import '../widget/ChooseAgeWidget.dart';
import '../widget/SetUpGlobalState.dart';

class AgeScreen extends StatefulWidget {
  const AgeScreen({
    super.key,
    required this.onContinue,
    required this.buttonText,
  });

  final VoidCallback onContinue;
  final String buttonText;

  @override
  State<AgeScreen> createState() => AgeScreenState();
}

class AgeScreenState extends State<AgeScreen> {
  @override
  Widget build(BuildContext context) {
    final age = context.select((SetupCubit cubit) => cubit.state.age);
    return Column(
      children: [
        ChetkiOvozLekin(
          margin: true,
          isColor: false,
          title: 'How Old Are You?',
          description: Constants.ageDescription,
        ),
        SizedBox(height: Constants.contentSpacing),
        SizedBox(height: 80),
        Text(
          age == null ? '18' : age.toString(),
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.w700,
            fontSize: 64,
            color: AppColors.instance.white,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 10),
        AgePickerWidget(
          initialAge: age ?? Constants.minimumAge,
          onChanged: (selectedAge) {
            context.read<SetupCubit>().selectAge(selectedAge);
          },
        ),
        Spacer(),
        AppButton(text: widget.buttonText, onTap: widget.onContinue),
        SizedBox(height: Constants.sectionSpacing),
      ],
    );
  }
}
