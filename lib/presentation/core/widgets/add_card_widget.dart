import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/core/widgets/list_card.dart';

class AdCardModel {
  // your card image (light or dark style)
  final String ribbonPath;   // ribbon image top-right corner

  const AdCardModel({
    
    required this.ribbonPath,
  });
}

class AdCardWidget extends StatelessWidget {
  final AdCardModel ad;
  final VoidCallback onTap;

  const AdCardWidget({super.key, required this.ad, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          // Full card image (handles both light & dark styles internally)
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: ListCard(ad: ad, onTap: onTap)
          ),

          // Ribbon image top-right
          Positioned(
            top: 0,
            right: 0,
            child: Image.asset(
              ad.ribbonPath,
              width: 54,
              height: 54,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}