import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:exam_project3/src/core/widget/AppBar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        isDark: true,
        title: "",
        actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(Icons.logout, size: 24, color: AppColors.white),
          ),
        ],
      ),
      body: Column(children: []),
    );
  }
}
