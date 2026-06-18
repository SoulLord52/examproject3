import 'package:exam_project3/src/features/auth/screens/ForgotPasswordPage.dart';
import 'package:exam_project3/src/features/auth/screens/SignInPage.dart';
import 'package:exam_project3/src/features/auth/screens/SignUpPage.dart';
import 'package:exam_project3/src/features/home/screens/HomePage.dart';
import 'package:exam_project3/src/features/home/widget/BottomNavigationBarWidget.dart';
import 'package:exam_project3/src/features/profile/screens/ProfilePage.dart';
import 'package:exam_project3/src/features/setup/screens/NavigationBetweenPages.dart';
import 'package:exam_project3/src/features/setup/screens/SetUpPage.dart';
import 'package:exam_project3/src/features/splash/screens/OnBoardingPage.dart';
import 'package:exam_project3/src/features/splash/screens/SplashScreen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const signUp = '/sign-up';
  static const signIn = '/sign-in';
  static const forgotPassword = '/forgot-password';
  static const setupWelcome = '/setup-welcome';
  static const setup = '/setup';
  static const home = '/home';
  static const bottomNav = '/bottom-nav';
  static const profile = '/profile';
}

class AppRouter {
  AppRouter._();

  static Widget _buildPage(String routeName) {
    switch (routeName) {
      case AppRoutes.splash:
        return const SplashScreen();
      case AppRoutes.onboarding:
        return const OnboardingScreen();
      case AppRoutes.signUp:
        return const SignUp();
      case AppRoutes.signIn:
        return const SignIn();
      case AppRoutes.forgotPassword:
        return const ForgotPassword();
      case AppRoutes.setupWelcome:
        return const SetupWelcomeScreen();
      case AppRoutes.setup:
        return const SetupScreen();
      case AppRoutes.home:
        return const HomeScreen();
      case AppRoutes.bottomNav:
        return const BottomNavigationBarWidget();
      case AppRoutes.profile:
        return const ProfilePage();
      default:
        return const SplashScreen();
    }
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute(
      settings: settings,
      builder: (_) => _buildPage(settings.name ?? AppRoutes.splash),
    );
  }

  static Future<T?> push<T extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
  }) {
    return Navigator.pushNamed<T>(
      context,
      routeName,
      arguments: arguments,
    );
  }

  static Future<T?> pushReplacement<T extends Object?, TO extends Object?>(
    BuildContext context,
    String routeName, {
    Object? arguments,
    TO? result,
  }) {
    return Navigator.pushReplacementNamed<T, TO>(
      context,
      routeName,
      arguments: arguments,
      result: result,
    );
  }

  static Future<T?> pushAndRemoveUntil<T extends Object?>(
    BuildContext context,
    String routeName,
    bool Function(Route<dynamic>) predicate, {
    Object? arguments,
  }) {
    return Navigator.pushNamedAndRemoveUntil<T>(
      context,
      routeName,
      predicate,
      arguments: arguments,
    );
  }
}
