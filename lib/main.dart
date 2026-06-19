import 'package:exam_project3/src/core/utils/consts/AppRouter.dart';
import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:exam_project3/src/features/home/widget/BottomNavigationBarWidget.dart';
import 'package:exam_project3/src/features/profile/cubit/ProfileCubit.dart';
import 'package:exam_project3/src/features/splash/screens/SplashScreen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:exam_project3/src/features/auth/cubit/AuthCubit.dart';
import 'package:exam_project3/src/features/home/cubit/HomeCubit.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../firebase_options.dart';
import 'package:exam_project3/src/features/setup/cubit/SetUpCubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
        BlocProvider(create: (context) => SetupCubit()),
        BlocProvider(create: (context) => ProfileCubit()),
        BlocProvider(create: (context) => HomeCubit()..loadExercises(limit: 5)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snap) {
        return ToastificationWrapper(
          child: MaterialApp(
            title: 'Exam Project 3',
            debugShowCheckedModeBanner: false,
            onGenerateRoute: AppRouter.onGenerateRoute,
            theme: ThemeData(
              scaffoldBackgroundColor: AppColors.instance.black,
              colorScheme: ColorScheme.light(),
            ),
            home: snap.hasData? BottomNavigationBarWidget() : SplashScreen(),
            initialRoute: snap.hasData? AppRoutes.bottomNav : AppRoutes.splash,
          ),
        );
      },
    );
  }
}
