import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppColors.dart';

class PurpleContainer extends StatelessWidget {
  const PurpleContainer({super.key, required this.height, required this.text});
  final double height;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 35),
      height: height,
      width: double.infinity,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.instance.purpleAccent),
      child: Text(
        text,
        style: GoogleFonts.workSans(
          fontWeight: FontWeight.w300,
          fontSize: 14,
          color: AppColors.instance.shadeblack,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}