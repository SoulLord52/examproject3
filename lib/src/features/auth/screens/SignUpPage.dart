import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:toastification/toastification.dart';
import '../../../core/service/GoogleService.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../../../core/validators/AppValidators.dart';
import '../../../core/widget/AppBar.dart';
import '../../../core/widget/AppButton.dart';
import '../../../core/widget/CustomTextFormField.dart';
import '../../home/screens/HomePage.dart';
import '../cubit/AuthCubit.dart';
import '../cubit/AuthState.dart';
import 'SignInPage.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneNumberController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Create Account", isDark: true, isLeading: true,),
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
                    title: Text(state.message, style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.red)),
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
                      "Let's start!",
                      style: GoogleFonts.workSans(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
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
                    SizedBox(height: 15),
                    CustomTextField(
                      hintText: 'Enter your phone number!',
                      labelText: 'Phone Number',
                      controller: _phoneNumberController,
                      prefixIcon: CupertinoIcons.phone,
                      validator: Validators.required,
                    ),
                    SizedBox(height: 15),
                    CustomTextField(
                      hintText: 'Enter your password!',
                      labelText: 'Password',
                      controller: _passwordController,
                      prefixIcon: CupertinoIcons.lock,
                      isPassword: true,
                      validator: Validators.password,
                    ),
                    SizedBox(height: 15),
                    CustomTextField(
                      hintText: 'Confirm your password!',
                      labelText: 'Password',
                      controller: _confirmPasswordController,
                      prefixIcon: CupertinoIcons.lock,
                      isPassword: true,
                      validator: (value) => Validators.confirmPassword(
                        value,
                        _passwordController.text,
                      ),
                    ),
                          ],
                        ),
                      ),
                  ),
                    SizedBox(height: 20,),
                    state is AuthLoading
                        ? CircularProgressIndicator()
                        : AppButton(
                      onTap: () {
                        if (!formKey.currentState!.validate()) {
                          return;
                        }
                        context.read<AuthCubit>().signUp(
                          email: _emailController.text,
                          password: _passwordController.text,
                        );
                      },
                      text: 'Sign Up >',
                    ),
                    SizedBox(height: 15),
                    Text(
                      "Or continue with",
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(height: 10),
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
                              Icon(Icons.account_circle_outlined, size: 18, color: AppColors.white,),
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
                              Icon(Icons.facebook, size: 18, color: AppColors.white,),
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
                            MaterialPageRoute(builder: (context) => SignIn()),
                          );
                        },
                        child: Text(
                          "Already have an account?",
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
