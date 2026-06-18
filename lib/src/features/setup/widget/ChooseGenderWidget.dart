import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppColors.dart';


class GenderSelector extends StatelessWidget {
  final String? tanlanganGender;
  final Function(String) onChanged;

  const GenderSelector({
    super.key,
    required this.tanlanganGender,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        genderItem(
          gender: "male",
          icon: Icons.male,
          title: 'Male',
        ),
        const SizedBox(height: 20),
        genderItem(
          gender: "female",
          icon: Icons.female,
          title: 'Female',
        ),
      ],
    );
  }

  Widget genderItem({
    required String gender,
    required IconData icon,
    required String title,
  }) {
    final isSelected = tanlanganGender == gender;

    return GestureDetector(
      onTap: () => onChanged(gender),
      child: Column(
        children: [
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected
                  ? AppColors.instance.golden
                  : const Color(0XFF3A3A3A),
              border: Border.all(
                color: AppColors.instance.white.withAlpha(110),
                width: 1,
              ),
            ),
            child: Icon(
              icon,
              size: 70,
              color: isSelected
                  ? AppColors.instance.black
                  : AppColors.instance.white,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.workSans(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}