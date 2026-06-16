import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';
import '../../../core/service/GoogleService.dart';
import '../../../core/validators/AppValidators.dart';
import '../../../core/widget/AppBar.dart';
import '../../../core/widget/AppButton.dart';
import '../../../core/widget/CustomTextFormField.dart';
import '../../home/screens/HomePage.dart';
import '../cubit/AuthCubit.dart';
import '../cubit/AuthState.dart';
import 'ForgotPasswordPage.dart';
import 'SignUpPage.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passWordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passWordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Sign In", isDark: true, isLeading: true),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: BlocConsumer<AuthCubit, AuthState>(
              listenWhen: (previous, current) {
                return previous.runtimeType != current.runtimeType;
              },
              listener: (context, state) {
                if (state is AuthError) {
                  toastification.show(
                    type: ToastificationType.error,
                    title: Text(
                      state.message,
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.red,
                      ),
                    ),
                  );
                } else if (state is AuthLoaded) {
                  toastification.show(
                    type: ToastificationType.success,
                    title: Text(
                      "Successfully authorized",
                      style: GoogleFonts.workSans(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  );
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => HomeScreen()),
                    (_) => false,
                  );
                }
              },
              builder: (context, state) {
                return Column(
                  children: [
                    Text(
                      "Welcome",
                      style: GoogleFonts.workSans(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        " Lorem ipsum dolor sit amet, consectetur adipiscing\n elit, sed do eiusmod tempor incididunt ut labore et\n                    dolore magna aliqua.",
                        style: GoogleFonts.workSans(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                    SizedBox(height: 40),
                    Container(
                      color: AppColors.purpleAccent,
                      width: double.infinity,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        child: Column(
                          children: [
                            CustomTextField(
                              hintText: 'Enter your email!',
                              labelText: 'Email',
                              controller: _emailController,
                              prefixIcon: CupertinoIcons.mail,
                              validator: Validators.email,
                            ),
                            SizedBox(height: 20),
                            CustomTextField(
                              hintText: 'Enter your password!',
                              labelText: 'Password',
                              controller: _passWordController,
                              isPassword: true,
                              prefixIcon: CupertinoIcons.lock,
                              validator: Validators.password,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => ForgotPassword(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Forgot Password?",
                                  style: GoogleFonts.workSans(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    state is AuthLoading
                        ? CircularProgressIndicator()
                        : AppButton(
                            onTap: () {
                              if (!formKey.currentState!.validate()) {
                                return;
                              }
                              context.read<AuthCubit>().signIn(
                                email: _emailController.text,
                                password: _passWordController.text,
                              );
                            },
                            text: 'Sign in >',
                          ),
                    SizedBox(height: 25),
                    Text(
                      "Or continue with",
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 15),
                    Row(
                      children: [
                        Spacer(),
                        OutlinedButton(
                          onPressed: () async {
                            final user = await GoogleAuthService.signInWithGoogle(
                              true,
                            );
                            if (user != null) {
                              debugPrint("Success: ${user.email}");
                              if (context.mounted) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => HomeScreen()),
                                );
                              }
                            } else {
                              debugPrint("Google sign in failed");
                            }
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Color(0XFF101622),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(20),
                              side: BorderSide(color: Color(0XFF101622)),
                            ),
                            fixedSize: Size(150, 50),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.account_circle_outlined,
                                size: 18,
                                color: AppColors.white,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Google",
                                style: GoogleFonts.workSans(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: 20),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: Color(0XFF101622),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(20),
                              side: BorderSide(color: Color(0XFF101622)),
                            ),
                            fixedSize: Size(150, 50),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.facebook,
                                size: 18,
                                color: AppColors.white,
                              ),
                              SizedBox(width: 10),
                              Text(
                                "Facebook",
                                style: GoogleFonts.workSans(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Spacer(),
                      ],
                    ),
                    SizedBox(height: 10),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => SignUp()),
                          );
                        },
                        child: Text(
                          "Don't have an account?",
                          style: GoogleFonts.workSans(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
