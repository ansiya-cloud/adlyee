import 'package:flutter/material.dart';

import 'package:flutter_application_1/presentation/core/widgets/add_card_widget.dart';

class ListCard extends StatelessWidget {
  final AdCardModel ad;
  final VoidCallback onTap;

  const ListCard({
    super.key,
    required this.ad,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 220,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Card Image
              
              // Ribbon Badge
              Positioned(
                top: 8,
                right: 8,
                child: Image.asset(
                  ad.ribbonPath,
                  width: 50,
                  height: 50,
                  fit: BoxFit.contain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
