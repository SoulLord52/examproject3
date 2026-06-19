import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/utils/consts/AppColors.dart';
import '../cubit/HomeCubit.dart';

class WorkoutCard extends StatefulWidget {
  const WorkoutCard({
    super.key,
    required this.title,
    required this.image,
    required this.duration,
    required this.kcal,
    required this.isFavorite,
    required this.id,
  });
  final String title;
  final String image;
  final String duration;
  final String kcal;
  final bool isFavorite;
  final String id;
  @override
  State<WorkoutCard> createState() => _WorkoutCardState();
}

class _WorkoutCardState extends State<WorkoutCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 230,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: AppColors.instance.black,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.network(
                  widget.image,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                  child: IconButton(
                    onPressed: () {
                      context.read<HomeCubit>().changeFavoriteStatus(
                        docId: widget.id,
                        currentStatus: widget.isFavorite,
                      );
                    },
                    icon: Icon(
                      widget.isFavorite ? CupertinoIcons.star_fill : CupertinoIcons.star,
                      color: AppColors.instance.yellow,
                    ),
                  ),
                ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.workSans(
                          color: AppColors.instance.yellow,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    IconButton(
                      onPressed: () {},
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.instance.purple,
                        minimumSize: Size(44, 44),
                        padding: EdgeInsets.zero,
                      ),
                      icon: Icon(
                        CupertinoIcons.play,
                        size: 20,
                        color: AppColors.instance.white,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Row(
                  children: [
                    Icon(
                      Icons.access_time_filled,
                      size: 18,
                      color: AppColors.instance.purple,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      widget.duration,
                      style: GoogleFonts.workSans(
                        color: Colors.white70,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.local_fire_department,
                      size: 18,
                      color: AppColors.instance.purple,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      widget.kcal,
                      style: GoogleFonts.workSans(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}