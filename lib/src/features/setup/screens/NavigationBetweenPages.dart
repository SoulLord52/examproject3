import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppRouter.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../cubit/SetUpCubit.dart';
import '../widget/SetUpGlobalState.dart';
import 'AgePage.dart';
import 'GenderPage.dart';
import 'GoalPage.dart';
import 'HeightPage.dart';
import 'WeightPage.dart';

class SetupScreen extends StatefulWidget {
  const SetupScreen({super.key});

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.instance.black,
      ),
    );
  }

  void _goToPreviousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: Constants.pageTransitionDuration,
        curve: Curves.ease,
      );
    }
  }

  void _goToNextPage() {
    if (_currentPage < Constants.totalPages - 1) {
      _pageController.nextPage(
        duration: Constants.pageTransitionDuration,
        curve: Curves.ease,
      );
    }
  }

  Future<void> _handleContinue() async {
    final setupCubit = context.read<SetupCubit>();
    final state = setupCubit.state;

    switch (_currentPage) {
      case 0:
        if (state.gender == null) {
          _showMessage('Please select your gender.');
          return;
        }
        print('Gender validated: ${state.gender}');
        _goToNextPage();
        break;

      case 1:
        if (state.age == null) {
          _showMessage('Please select your age.');
          return;
        }
        print('Age validated: ${state.age}');
        _goToNextPage();
        break;

      case 2:
        if (state.weight == null) {
          _showMessage('Please select your weight.');
          return;
        }
        print('Weight validated: ${state.weight}');
        _goToNextPage();
        break;

      case 3:
        if (state.height == null) {
          _showMessage('Please select your height.');
          return;
        }
        print('Height validated: ${state.height}');
        _goToNextPage();
        break;

      case 4:
        if (state.goal == null) {
          _showMessage('Please select your goal.');
          return;
        }
        print('Goal validated: ${state.goal}');

        try {
          await setupCubit.submitSetup();
          if (!mounted) return;
          _showMessage('Onboarding completed successfully!');
          print('Navigation: Onboarding complete, going to home screen');
          AppRouter.pushAndRemoveUntil(
            context,
            AppRoutes.bottomNav,
            (route) => false,
          );
        } catch (error) {
          if (!mounted) return;
          _showMessage('Error: ${error.toString()}');
          print('Error during submission: $error');
        }
        break;
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
        canPop: false,
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: Constants.horizontalPadding,
                vertical: Constants.verticalPadding,
              ),
              child: Column(
                children: [
                  if (_currentPage > 0)
                    GestureDetector(
                      onTap: _goToPreviousPage,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          SizedBox(width: 35),
                          Icon(Icons.arrow_left,
                              color: AppColors.instance.yellow),
                          SizedBox(width: 9),
                          Text(
                            'Back',
                            style: GoogleFonts.workSans(
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                              color: AppColors.instance.golden,
                            ),
                          ),
                          Spacer(),
                        ],
                      ),
                    ),

                  const SizedBox(height: 30),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(),
                      onPageChanged: (index) {
                        setState(() => _currentPage = index);
                        print('Page changed to: $index');
                      },
                      children: [
                        GenderScreen(
                          onContinue: _handleContinue,
                          buttonText: 'Continue',
                        ),
                        AgeScreen(
                          onContinue: _handleContinue,
                          buttonText: 'Continue',
                        ),
                        WeightScreen(
                          onContinue: _handleContinue,
                          buttonText: 'Continue',
                        ),
                        HeightScreen(
                          onContinue: _handleContinue,
                          buttonText: 'Continue',
                        ),
                        GoalScreen(
                          onContinue: _handleContinue,
                          buttonText: 'Finish',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        );
    }
}
