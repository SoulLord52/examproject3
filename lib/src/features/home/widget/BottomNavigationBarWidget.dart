import 'package:exam_project3/src/features/profile/screens/ProfilePage.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/utils/consts/AppColors.dart';
import '../screens/HomePage.dart';


class BottomNavigationBarWidget extends StatefulWidget {
  const BottomNavigationBarWidget({super.key});

  @override
  State<BottomNavigationBarWidget> createState() => _BottomNavigationBarWidgetState();
}

class _BottomNavigationBarWidgetState extends State<BottomNavigationBarWidget> {
  int _selectedIndex = 0;

  late final List<Widget> _pages = [
    HomeScreen(),
    Center(child: Text('Search Page is coming soon!', style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.instance.white),)),
    Center(child: Text('Favorites Page is coming soon!', style: GoogleFonts.workSans(fontWeight: FontWeight.bold, fontSize: 20, color: AppColors.instance.white),)),
    ProfilePage()
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        height: 60,
        color: AppColors.instance.purpleAccent,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildNavItem(CupertinoIcons.home, 0, ),
            _buildNavItem(CupertinoIcons.doc_text, 1, ),
            _buildNavItem(CupertinoIcons.star, 2, ),
            _buildNavItem(CupertinoIcons.person, 3, ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index,) {
    final isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 30,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w100,
            color: AppColors.instance.white,
          ),
        ],
      ),
    );
  }
}
