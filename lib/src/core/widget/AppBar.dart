import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar(
      {super.key,
        this.isLeading = false,
        required this.title,
        this.actions = const [],
        this.isDark = false});
  final String title;
  final List<Widget> actions;
  final bool isLeading;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: isDark == true ? AppColors.instance.black : AppColors.instance.white,
      centerTitle: true,
      actions: actions,
      leading: isLeading == true ? IconButton(onPressed: () {}, icon: Icon( Icons.arrow_left, size: 30, color: AppColors.instance.yellow,)) : null,
      title: Text(
        title,
        style: GoogleFonts.workSans(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.instance.yellow),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, kToolbarHeight.toDouble());
}