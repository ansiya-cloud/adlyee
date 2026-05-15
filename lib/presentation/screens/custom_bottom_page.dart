import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/addcards/pages/post_add_screen.dart';
import 'package:flutter_application_1/features/favourites/favourites_screen.dart';
import 'package:flutter_application_1/features/home/presentation/pages/homescreen.dart';
import 'package:flutter_application_1/features/adPlay/screens/play_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, -2),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 10,
            ),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BottomNavItem(
                      activeImage: AppAssets.homeSelected,
                      image: AppAssets.home,
                      isActive: currentIndex == 0,
                      onTap: () => onTap(0),
                    ),

                    BottomNavItem(
                      activeImage: AppAssets.heartSelected,
                      image: AppAssets.heart,
                      isActive: currentIndex == 1,
                      onTap: () => onTap(1),
                    ),

                    BottomNavItem(
                      activeImage: AppAssets.playSelected,
                      image: AppAssets.play,
                      isActive: currentIndex == 2,
                      onTap: () => onTap(2),
                    ),

                    const SizedBox(width: 40),
                  ],
                ),

                Positioned(
                  right: 0,
                  bottom: -10,
                  top: 0,
                  child: Transform.translate(
                    offset: const Offset(10, -10),
                    child: BottomNavItem(
                      activeImage: AppAssets.addNav,
                      image: AppAssets.addNav,
                      isActive: currentIndex == 3,
                      onTap: () => onTap(3),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BottomNavItem extends StatelessWidget {
  final String image;
  final String activeImage;
  final bool isActive;
  final VoidCallback onTap;

  const BottomNavItem({
    super.key,
    required this.image,
    required this.activeImage,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      
      onTap: onTap,
      child: SvgPicture.asset(
        isActive ? activeImage : image,
      ),
    );
  }
}