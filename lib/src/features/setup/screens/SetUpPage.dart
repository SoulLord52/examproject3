import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppRouter.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../../../core/widget/AppButton.dart';
import '../widget/PurpleContainerWidget.dart';

class SetupWelcomeScreen extends StatelessWidget {
  const SetupWelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Image.network(
              'https://images.unsplash.com/photo-1518611012118-696072aa579a?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8NDd8fGd5bXxlbnwwfHwwfHx8MA%3D%3D',
              width: double.infinity,
              height: double.infinity,
              filterQuality: FilterQuality.high,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(24),
                  child: Text(
                    'Consistency Is\nThe Key To progress.\nDon\'t Give Up!',
                    style: GoogleFonts.workSans(
                      fontWeight: FontWeight.w500,
                      fontSize: 30,
                      color: AppColors.instance.golden,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                PurpleContainer(text: 'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.', height: 80,),
                Spacer(),
                AppButton(
                  text: 'Next',
                  onTap: () => AppRouter.push(context, AppRoutes.setup),
                ),
                SizedBox(height: 25),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

