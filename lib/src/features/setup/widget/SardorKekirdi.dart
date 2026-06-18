import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppColors.dart';
class ChetkiOvozLekin extends StatelessWidget {
  const ChetkiOvozLekin({
    super.key,
    required this.title,
    required this.description, required this.isColor, required this.margin,
  });
  final String title;
  final String description;
  final bool isColor;
  final bool margin;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: GoogleFonts.workSans(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: AppColors.instance.white,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          margin: margin == true ? EdgeInsets.symmetric(horizontal: 35) : null,
          decoration: BoxDecoration(
            color:  isColor == true ? AppColors.instance.purpleAccent.withValues(alpha: 0.3) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            description,
            style: GoogleFonts.workSans(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              color: AppColors.instance.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}