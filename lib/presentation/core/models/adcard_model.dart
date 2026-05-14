 import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/core/widgets/add_card_widget.dart';


// // ── Mock data — replace imagePaths with your actual assets ──
import 'package:flutter/material.dart';



final List<AdCardModel> todayAds = [
  const AdCardModel(
   
    ribbonPath: 'assets/images/ribbon_grey.png',
  ),
  const AdCardModel(
   
    ribbonPath: 'assets/images/ribbon_red.png',
  ),
  const AdCardModel(
   
    ribbonPath: 'assets/images/ribbon_green.png',
  ),
  const AdCardModel(
    
    ribbonPath: 'assets/images/ribbon_pink.png',
  ),
];


final List<AdCardModel> yesterdayAds = [
  const AdCardModel(
   
    ribbonPath: 'assets/images/ribbon_red.png',
  ),
  const AdCardModel(
  
    ribbonPath: 'assets/images/ribbon_grey.png',
  ),
  const AdCardModel(
   
    ribbonPath: 'assets/images/ribbon_pink.png',
  ),
  const AdCardModel(
    
    ribbonPath: 'assets/images/ribbon_green.png',
  ),
];



class AdsSection extends StatelessWidget {
  final VoidCallback onCardTap;
  const AdsSection({super.key, required this.onCardTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionHeader(title: 'Today'),
        const SizedBox(height: 10),
        _AdsGrid(ads: todayAds, onCardTap: onCardTap),

        const SizedBox(height: 20),

        const _SectionHeader(title: 'Yesterday'),
        const SizedBox(height: 10),
        _AdsGrid(ads: yesterdayAds, onCardTap: onCardTap),

        const SizedBox(height: 100),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: Colors.black87)),
          const Text('Total 100 Results',
              style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

class _AdsGrid extends StatelessWidget {
  final List<AdCardModel> ads;
  final VoidCallback onCardTap;
  const _AdsGrid({required this.ads, required this.onCardTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 2,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemBuilder: (context, index) => AdCardWidget(
          ad: ads[index],
          onTap: onCardTap,
        ),
      ),
    );
  }
}