import 'package:flutter/material.dart';

class OnboardingModel {
  final String image;
  final IconData icon;
  final String title;

  OnboardingModel({
    required this.image,
    required this.icon,
    required this.title,
  });
}

final pages = [
  OnboardingModel(
    image: "https://images.unsplash.com/photo-1576678927484-cc907957088c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTR8fGd5bXxlbnwwfHwwfHx8MA%3D%3D",
    icon: Icons.directions_run,
    title: "Start Your Journey Towards A More Active Lifestyle",
  ),

  OnboardingModel(
    image: "https://images.unsplash.com/photo-1637430308606-86576d8fef3c?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTF8fGd5bXxlbnwwfHwwfHx8MA%3D%3D",
    icon: Icons.restaurant,
    title: "Find Nutrition Tips That Fit Your Lifestyle",
  ),

  OnboardingModel(
    image: "https://images.unsplash.com/photo-1590487988256-9ed24133863e?w=600&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTB8fGd5bXxlbnwwfHwwfHx8MA%3D%3D",
    icon: Icons.groups,
    title: "A Community For You, Challenge Yourself",
  ),
];