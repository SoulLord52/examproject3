import 'package:exam_project3/src/core/utils/consts/AppColors.dart';
import 'package:exam_project3/src/features/home/widget/WeeklyChallangeCardWidget.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/widget/ShimmerWidget.dart';
import '../../profile/cubit/ProfileCubit.dart';
import '../../profile/cubit/ProfileState.dart';
import '../cubit/HomeCubit.dart';
import '../cubit/HomeState.dart';
import '../widget/HomeCategoryItemWidget.dart';
import '../widget/WorkOutCardWidget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.instance.black,
        title: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state.status == ProfileStatus.loading) {
                return ShimmerWidget();
              } else if (state.status == ProfileStatus.success) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                'Hi, ${state.user?.fullName ?? 'Guest'}',
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: AppColors.instance.purpleAccent,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                  ],
                );
              } else if (state.status == ProfileStatus.error) {
                return Text(
                  'No found data',
                  style: GoogleFonts.workSans(
                    fontWeight: FontWeight.w500,
                    fontSize: 20,
                    color: Colors.red,
                  ),
                );
              } else {
                return SizedBox();
              }
            },
        ),
              actions: [
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(
              CupertinoIcons.search,
              size: 24,
              color: AppColors.instance.purple,
            ),
          ),
          SizedBox(width: 5),
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(
              CupertinoIcons.bell_fill,
              size: 24,
              color: AppColors.instance.purple,
            ),
          ),
          SizedBox(width: 5),
          IconButton(
            onPressed: () {
              FirebaseAuth.instance.signOut();
            },
            icon: Icon(
              CupertinoIcons.person_fill,
              size: 24,
              color: AppColors.instance.purple,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "It's time to challenge your limits.",
              style: GoogleFonts.workSans(
                fontSize: 16,
                color: AppColors.instance.white,
              ),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                HomeCategoryItem(
                  icon: Icons.fitness_center,
                  title: "Workout",
                  isSelected: true,
                ),
                Container(
                  width: 1,
                  height: 50,
                  color: AppColors.instance.purple,
                ),
                HomeCategoryItem(
                  icon: Icons.assignment,
                  title: "Progress\nTracking",
                ),
                Container(
                  width: 1,
                  height: 50,
                  color: AppColors.instance.purple,
                ),
                HomeCategoryItem(
                  icon: Icons.apple,
                  title: "Nutrition",
                ),
                Container(
                  width: 1,
                  height: 50,
                  color: AppColors.instance.purple,
                ),
                HomeCategoryItem(
                  icon: Icons.groups,
                  title: "Community",
                ),
              ],
            ),
            SizedBox(height: 20),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state.status == HomeStatus.loading) {
                  return SizedBox(
                    height: 250,
                    child: Center(
                      child: CardShimmer(),
                    ),
                  );
                }
                if (state.status == HomeStatus.error) {
                  return SizedBox(
                    height: 250,
                    child: Center(
                      child: Text(
                        state.errorText ?? "Error",
                        style: GoogleFonts.workSans(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  );
                }
                return SizedBox(
                  height: 250,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: state.exercises.length,
                    itemBuilder: (_, index) {
                      final workout = state.exercises[index];
                      return WorkoutCard(
                        isFavorite: workout.isFavorite,
                        id: workout.id,
                        title: workout.title,
                        image: workout.image,
                        duration: workout.duration,
                        kcal: workout.kcal,
                      );
                    },
                  ),
                );
              },
            ),
            SizedBox(height: 25),
            WeeklyChallengeCard(),
          ],
        ),
      ),
    );
  }
}
