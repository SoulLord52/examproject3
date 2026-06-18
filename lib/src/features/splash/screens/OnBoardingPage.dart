import 'dart:ui';

import 'package:exam_project3/src/core/utils/consts/AppRouter.dart';
import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../model/OnBoardingModel.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController controller = PageController();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        controller: controller,
        itemCount: pages.length,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        itemBuilder: (_, index) {
          final page = pages[index];
          return Stack(
            children: [
              Positioned.fill(
                child: Image.network(page.image, fit: BoxFit.cover),
              ),
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: TextButton(
                          onPressed: () {
                            AppRouter.pushReplacement(context, AppRoutes.signUp);
                          },
                          child: Text(
                            "Skip >",
                            style: GoogleFonts.workSans(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppColors.instance.yellow,
                            ),
                          ),
                        ),
                      ),
                      Spacer(),
                      Container(
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.instance.regular,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            Icon(page.icon, color: AppColors.instance.yellow, size: 40),
                            SizedBox(height: 16),
                            Text(
                              page.title,
                              textAlign: TextAlign.center,
                              style: GoogleFonts.workSans(
                                color: AppColors.instance.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(pages.length, (dotIndex) {
                                return Container(
                                  margin: EdgeInsets.symmetric(horizontal: 4),
                                  width: currentIndex == dotIndex ? 24 : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color: currentIndex == dotIndex
                                        ? AppColors.instance.white
                                        : AppColors.instance.white54,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 30),
                      SizedBox(
                        width: 200,
                        height: 50,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(30),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: ElevatedButton(
                              onPressed: () {
                                if (currentIndex == pages.length - 1) {
                                  AppRouter.pushReplacement(
                                    context,
                                    AppRoutes.signUp,
                                  );
                                } else {
                                  controller.nextPage(
                                    duration: Duration(milliseconds: 300),
                                    curve: Curves.easeInOut,
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.15),
                                shadowColor: Colors.transparent,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  side: BorderSide(color: AppColors.instance.white, width: 1),
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              child: Text(
                                currentIndex == pages.length - 1
                                    ? "Get Started"
                                    : "Next",
                                style: GoogleFonts.workSans(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.instance.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 200),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
