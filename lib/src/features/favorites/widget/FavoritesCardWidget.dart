import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/model/FitnessModel.dart';
import '../../../core/utils/consts/AppColors.dart';

Widget FavoriteCard(FitnessModel item) {
  return Container(
    height: 140,
    width: double.infinity,
    decoration: BoxDecoration(
      color: AppColors.instance.white,
      borderRadius: BorderRadius.circular(24),
    ),
    child: Row(
      children: [
        Expanded(
          flex: 6,
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  item.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.workSans(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(CupertinoIcons.time, size: 16, color: AppColors.instance.black),
                    SizedBox(width: 4),
                    Text(item.duration, style: GoogleFonts.workSans(fontSize: 16, color: Colors.black54)),
                    SizedBox(width: 10),
                    Icon(CupertinoIcons.flame_fill, size: 14, color: AppColors.instance.black),
                    SizedBox(width: 4),
                    Text(item.kcal, style: GoogleFonts.workSans(fontSize: 16, color: Colors.black54)),
                  ],
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: Stack(
            children: [
              Positioned.fill(
                child: ClipRRect(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  child: Image.network(
                    item.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Center(
                child: Container(
                  padding: EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(CupertinoIcons.play_fill, size: 16, color: Colors.white),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Icon(
                  CupertinoIcons.star_fill,
                  color: AppColors.instance.yellow,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
