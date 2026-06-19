import 'package:exam_project3/src/core/widget/ShimmerWidget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppColors.dart';
import '../cubit/ProfileCubit.dart';
import '../cubit/ProfileState.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: AppColors.instance.purpleAccent,
        automaticallyImplyLeading: false,
        title: Text(
          "My Profile",
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColors.instance.white,
          ),
        ),
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.status == ProfileStatus.loading) {
            return Center(child: ShimmerWidget());
          }
          if (state.status == ProfileStatus.error) {
            return Center(child: Text(state.errorMessage ?? "Unknown error"));
          }
          final user = state.user;
          double topSectionHeight = 300;
          double cardHeight = 75;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: topSectionHeight,
                    color: AppColors.instance.purpleAccent,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(height: 60),
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: AppColors.instance.white,
                          backgroundImage:
                              FirebaseAuth.instance.currentUser?.photoURL !=
                                  null
                              ? NetworkImage(
                                  FirebaseAuth.instance.currentUser!.photoURL!,
                                )
                              : null,
                          child:
                              FirebaseAuth.instance.currentUser?.photoURL ==
                                  null
                              ? Icon(
                                  CupertinoIcons.person_fill,
                                  size: 44,
                                  color: Colors.black,
                                )
                              : null,
                        ),
                        Text(
                          FirebaseAuth.instance.currentUser?.displayName ??
                              user?.fullName ??
                              "No name",
                          style: GoogleFonts.workSans(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.instance.white,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          user?.email ?? "no email",
                          style: GoogleFonts.workSans(
                            color: AppColors.instance.white.withOpacity(0.8),
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Birthday: April 1st",
                          style: GoogleFonts.workSans(
                            color: AppColors.instance.white.withOpacity(0.9),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      color: AppColors.instance.black,
                      padding: EdgeInsets.only(
                        top: (cardHeight / 2) + 20,
                        left: 20,
                        right: 20,
                      ),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: [
                                IconButton.filled(
                                  onPressed: () {},
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.instance.purpleAccent,
                                  ),
                                  icon: Icon(
                                    CupertinoIcons.person,
                                    size: 32,
                                    color: AppColors.instance.white,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Profile",
                                  style: GoogleFonts.workSans(
                                    color: AppColors.instance.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  size: 24,
                                  color: AppColors.instance.yellow,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: [
                                IconButton.filled(
                                  onPressed: () {},
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.instance.purpleAccent,
                                  ),
                                  icon: Icon(
                                    CupertinoIcons.lock_fill,
                                    size: 32,
                                    color: AppColors.instance.white,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Privacy and Policy",
                                  style: GoogleFonts.workSans(
                                    color: AppColors.instance.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  size: 24,
                                  color: AppColors.instance.yellow,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: [
                                IconButton.filled(
                                  onPressed: () {},
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.instance.purpleAccent,
                                  ),
                                  icon: Icon(
                                    CupertinoIcons.settings,
                                    size: 32,
                                    color: AppColors.instance.white,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Settings",
                                  style: GoogleFonts.workSans(
                                    color: AppColors.instance.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  size: 24,
                                  color: AppColors.instance.yellow,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10,),
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: [
                                IconButton.filled(
                                  onPressed: () {},
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.instance.purpleAccent,
                                  ),
                                  icon: Icon(
                                    Icons.support_agent,
                                    size: 32,
                                    color: AppColors.instance.white,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Help",
                                  style: GoogleFonts.workSans(
                                    color: AppColors.instance.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                                Spacer(),
                                Icon(
                                  Icons.arrow_forward_ios_outlined,
                                  size: 24,
                                  color: AppColors.instance.yellow,
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 10),
                          InkWell(
                            onTap: () {},
                            child: Row(
                              children: [
                                IconButton.filled(
                                  onPressed: () {},
                                  style: IconButton.styleFrom(
                                    backgroundColor: AppColors.instance.purpleAccent,
                                  ),
                                  icon: Icon(
                                    CupertinoIcons.square_arrow_right,
                                    size: 32,
                                    color: AppColors.instance.white,
                                  ),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Log out",
                                  style: GoogleFonts.workSans(
                                    color: AppColors.instance.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: topSectionHeight - (cardHeight / 2),
                left: 24,
                right: 24,
                child: Container(
                  height: cardHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: AppColors.instance.purple,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${user?.weight.toString() ?? "0"} Kg",
                              style: GoogleFonts.workSans(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.instance.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Weight",
                              style: GoogleFonts.workSans(
                                fontSize: 13,
                                color: AppColors.instance.white.withOpacity(
                                  0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      VerticalDivider(
                        color: AppColors.instance.white.withOpacity(0.3),
                        thickness: 1,
                        indent: 15,
                        endIndent: 15,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              user?.age.toString() ?? "0",
                              style: GoogleFonts.workSans(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.instance.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Years Old",
                              style: GoogleFonts.workSans(
                                fontSize: 13,
                                color: AppColors.instance.white.withOpacity(
                                  0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      VerticalDivider(
                        color: AppColors.instance.white.withOpacity(0.3),
                        thickness: 1,
                        indent: 15,
                        endIndent: 15,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "${user?.height.toString() ?? "0"} CM",
                              style: GoogleFonts.workSans(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.instance.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Height",
                              style: GoogleFonts.workSans(
                                fontSize: 13,
                                color: AppColors.instance.white.withOpacity(
                                  0.7,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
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
