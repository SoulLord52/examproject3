import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:toastification/toastification.dart';
import '../../../core/validators/AppValidators.dart';
import '../../../core/widget/AppButton.dart';
import '../../../core/widget/CustomTextFormField.dart';
import '../cubit/AuthCubit.dart';
import '../cubit/AuthState.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  TextEditingController emailController = TextEditingController();
  final phoneMask = MaskTextInputFormatter(
    mask: '##-###-##-##',
    filter: {"#": RegExp(r'[0-9]')},
  );
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_ios_new_outlined, color: AppColors.instance.yellow),
        ),centerTitle: true,
        backgroundColor: Colors.black,
        title: Text(
          "Forgotten Password",
          style: GoogleFonts.workSans(
            fontSize: 18,
            color: AppColors.instance.yellow,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: BlocListener<AuthCubit, AuthState>(
              listenWhen: (previous, current) {
                return previous.runtimeType != current.runtimeType;
              },
              listener: (context, state) {
                if (state is AuthPasswordResetSuccess) {
                  toastification.show(
                    type: ToastificationType.success,
                    title: Text(
                      "Check your email!",
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  );
                } else if (state is AuthError) {
                  toastification.show(
                    type: ToastificationType.error,
                    title: Text(
                      state.message,
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  );
                }
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Forgot password?",
                    style: GoogleFonts.workSans(
                      fontWeight: FontWeight.bold,
                      fontSize: 26,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 15,),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore\n                            magna aliqua. ",
                      style: GoogleFonts.workSans(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
              Container(
                color: AppColors.instance.purpleAccent,
                width: double.infinity,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Column(
                    children: [
                  CustomTextField(
                    hintText: "Enter your email!",
                    labelText: "Email",
                    controller: emailController,
                    prefixIcon: CupertinoIcons.mail,
                    validator: Validators.email,
                  ),
                    ],
                  ),
                ),
              ),
                  SizedBox(height: 30),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      if (state is AuthLoading) {
                        return CircularProgressIndicator();
                      }
                      return AppButton(
                        onTap: () {
                          if (!formKey.currentState!.validate()) {
                            return;
                          }
                          context.read<AuthCubit>().forgotPassword(
                            email: emailController.text,
                          );
                        },
                        text: "Continue",
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
