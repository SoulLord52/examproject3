import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:exam_project3/src/core/widget/ShimmerWidget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/model/FitnessModel.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../widget/FavoritesCardWidget.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.instance.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(CupertinoIcons.left_chevron,
              color: AppColors.instance.purpleAccent),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          "Favorites",
          style: GoogleFonts.workSans(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: AppColors.instance.purpleAccent,
          ),
        ),
        actions: [
          IconButton(icon: Icon(
              CupertinoIcons.search, color: AppColors.instance.purpleAccent),
              onPressed: () {}),
          IconButton(icon: Icon(
              CupertinoIcons.bell_fill, color: AppColors.instance.purpleAccent),
              onPressed: () {}),
          IconButton(icon: Icon(CupertinoIcons.person_fill,
              color: AppColors.instance.purpleAccent), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('fitness')
                    .where('isFavorite', isEqualTo: true)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CardShimmer());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(child: Text("No favorites yet",
                        style: GoogleFonts.workSans(color: Colors.white)));
                  }

                  final favoriteExercises = snapshot.data!.docs.map((doc) {
                    return FitnessModel.fromJson(doc.data() as Map<
                        String,
                        dynamic>, doc.id);
                  }).toList();

                  return ListView.separated(
                    itemCount: favoriteExercises.length,
                    separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      final item = favoriteExercises[index];
                      return FavoriteCard(item);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
