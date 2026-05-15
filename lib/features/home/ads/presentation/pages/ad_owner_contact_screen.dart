// import 'package:dartz/dartz.dart' as ListingTag;
// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/application/core/utils/app_assets.dart';
// import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:google_fonts/google_fonts.dart';

// import '../../../domain/entities/listing_entity.dart';

// class AdOwnerContactScreen extends StatefulWidget {
//   final ListingEntity listing;

//   const AdOwnerContactScreen({super.key, required this.listing});

//   @override
//   State<AdOwnerContactScreen> createState() => _AdOwnerContactScreenState();
// }

// class _AdOwnerContactScreenState extends State<AdOwnerContactScreen> {
//   final PageController _pageController = PageController(viewportFraction: 0.88);
//   int _currentPage = 0;
//   bool _isFavourite = false;
//   bool _availableOnWhatsApp = true;
//   String _suitability = 'Suitable'; // 'Suitable', 'ContactAgain', 'NotSuitable'

//   static const primaryColor = Color(0xFF2D6DA8);

//   final List<String> _images = ['img1', 'img2', 'img3'];

//   @override
//   Widget build(BuildContext context) {
//     final listing = widget.listing;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildTopBar(context),
//               _buildAdRefRow(listing),
//               const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
//               _buildTitleSection(listing),
//               const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
//               const SizedBox(height: 16),
//               _buildDescription(listing),
//               const SizedBox(height: 16),
//               _buildImageCarousel(),
//               const SizedBox(height: 20),
//               const Divider(height: 1, thickness: 1,
//                   color: Color(0xFFEEEEEE), indent: 16, endIndent: 16),
//               const SizedBox(height: 16),
//               _buildLocationRow(listing),
//               const SizedBox(height: 16),
//               const Divider(height: 1, thickness: 1,
//                   color: Color(0xFFEEEEEE), indent: 16, endIndent: 16),
//               const SizedBox(height: 16),
//               _buildRegisteredNumber(),
//               const SizedBox(height: 16),
//               const Divider(height: 1, thickness: 1,
//                   color: Color(0xFFEEEEEE), indent: 16, endIndent: 16),
//               const SizedBox(height: 16),
//               _buildExpiryRow(),
//               const SizedBox(height: 20),
//               const Divider(height: 1, thickness: 1,
//                   color: Color(0xFFEEEEEE), indent: 16, endIndent: 16),
//               const SizedBox(height: 16),

//               // ── NEW sections ────────────────────────────────────
//               _buildContactOwnerSection(),
//               const SizedBox(height: 16),
//               _buildSuitabilitySection(),
//               const SizedBox(height: 16),
//               Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: SvgPicture.asset(AppAssets.bannerAd),
//               ),
//               const SizedBox(height: 24),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ─── Top Bar ─────────────────────────────────────────────────────────

//   Widget _buildTopBar(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       child: Row(
//         children: [
//           GestureDetector(
//             onTap: () => Navigator.pop(context),
//             child: const Icon(Icons.arrow_back, color: Colors.black, size: 22),
//           ),
//           const Spacer(),
//           _circleButton(
//             icon: _isFavourite ? Icons.favorite : Icons.favorite_border,
//             onTap: () => setState(() => _isFavourite = !_isFavourite),
//           ),
//           const SizedBox(width: 10),
//           _circleButton(
//             icon: Icons.share_outlined,
//             onTap: () {},
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _circleButton({required IconData icon, required VoidCallback onTap}) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 44,
//         height: 44,
//         decoration: const BoxDecoration(
//           color: primaryColor,
//           shape: BoxShape.circle,
//         ),
//         child: Icon(icon, color: Colors.white, size: 20),
//       ),
//     );
//   }

//   // ─── Ad Ref Row ──────────────────────────────────────────────────────

//   Widget _buildAdRefRow(ListingEntity listing) {
//     final badgeConfig = switch (listing.activityStatus) {
//       ListingActivityStatus.active => (
//           Colors.green.shade50,
//           Colors.green.shade300,
//           Colors.green.shade700,
//           'Active'
//         ),
//       ListingActivityStatus.expiringSoon => (
//           const Color(0xFFFFF3E0),
//           Colors.orange.shade300,
//           Colors.orange.shade800,
//           'Expiring Soon'
//         ),
//       ListingActivityStatus.expired => (
//           const Color(0xFFFFEBEE),
//           Colors.red.shade300,
//           Colors.red.shade700,
//           'Expired'
//         ),
//       null => (
//           Colors.green.shade50,
//           Colors.green.shade300,
//           Colors.green.shade700,
//           'Active'
//         ),
//     };

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           RichText(
//             text: TextSpan(
//               style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
//               children: const [
//                 TextSpan(text: 'Ad Ref : '),
//                 TextSpan(
//                   text: '0123456789',
//                   style: TextStyle(color: Colors.black87),
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
//             decoration: BoxDecoration(
//               color: badgeConfig.$1,
//               borderRadius: BorderRadius.circular(20),
//               border: Border.all(color: badgeConfig.$2),
//             ),
//             child: Text(
//               badgeConfig.$4,
//               style: GoogleFonts.poppins(
//                 color: badgeConfig.$3,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── Title Section ───────────────────────────────────────────────────

//   Widget _buildTitleSection(ListingEntity listing) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Expanded(
//                 child: Wrap(
//                   crossAxisAlignment: WrapCrossAlignment.center,
//                   spacing: 8,
//                   runSpacing: 6,
//                   children: [
//                     Text(
//                       listing.title,
//                       style: GoogleFonts.poppins(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     // if (listing.tag != ListingTag.none)
//                     //   _tagPill(listing.tag),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 8),
//               Row(
//                 children: [
//                   const Icon(Icons.remove_red_eye_outlined,
//                       size: 15, color: Colors.grey),
//                   const SizedBox(width: 4),
//                   Text('${listing.views}',
//                       style: GoogleFonts.poppins(
//                           fontSize: 13, color: Colors.black87)),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           RichText(
//             text: TextSpan(
//               style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
//               children: const [
//                 TextSpan(text: 'Posted : '),
//                 TextSpan(
//                   text: '22 Jul 2025 | 10:00 AM',
//                   style: TextStyle(color: Colors.black87),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Widget _tagPill(ListingTag tag) {
//   //   final config = switch (tag) {
//   //     ListingTag.newTag => (Colors.green, 'New'),
//   //     ListingTag.featured => (const Color(0xFF9C27B0), 'Featured'),
//   //     ListingTag.urgent => (Colors.red, 'Urgent'),
//   //     ListingTag.none => (Colors.transparent, ''),
//   //   };
//   //   if (config.$1 == Colors.transparent) return const SizedBox.shrink();
//   //   return Container(
//   //     padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//   //     decoration: BoxDecoration(
//   //       color: config.$1,
//   //       borderRadius: BorderRadius.circular(20),
//   //     ),
//   //     child: Text(config.$2,
//   //         style: GoogleFonts.poppins(
//   //           color: Colors.white,
//   //           fontSize: 11,
//   //           fontWeight: FontWeight.w600,
//   //         )),
//   //   );
//   // }

//   // ─── Description ─────────────────────────────────────────────────────

//   Widget _buildDescription(ListingEntity listing) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Text(
//         listing.description,
//         style: GoogleFonts.poppins(
//             fontSize: 14, color: Colors.black87, height: 1.65),
//       ),
//     );
//   }

//   // ─── Image Carousel ──────────────────────────────────────────────────

//   Widget _buildImageCarousel() {
//     return Column(
//       children: [
//         SizedBox(
//           height: 200,
//           child: PageView.builder(
//             controller: _pageController,
//             itemCount: _images.length,
//             onPageChanged: (i) => setState(() => _currentPage = i),
//             itemBuilder: (context, index) {
//               return Container(
//                 margin: const EdgeInsets.only(right: 8),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(12),
//                   color: Colors.grey.shade300,
//                 ),
//                 clipBehavior: Clip.hardEdge,
//                 child: const Icon(Icons.image, size: 50, color: Colors.white54),
//                 // Replace: Image.network(listing.images[index], fit: BoxFit.cover)
//               );
//             },
//           ),
//         ),
//         const SizedBox(height: 10),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(
//             _images.length,
//             (i) => AnimatedContainer(
//               duration: const Duration(milliseconds: 250),
//               margin: const EdgeInsets.symmetric(horizontal: 3),
//               width: i == _currentPage ? 16 : 6,
//               height: 6,
//               decoration: BoxDecoration(
//                 color: i == _currentPage
//                     ? primaryColor
//                     : Colors.grey.shade300,
//                 borderRadius: BorderRadius.circular(4),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   // ─── Location ────────────────────────────────────────────────────────

//   Widget _buildLocationRow(ListingEntity listing) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Row(
//             children: [
//              SvgPicture.asset(AppAssets.googlemap),
//               const SizedBox(width: 6),
//               Text(
//                 listing.location.isNotEmpty
//                     ? 'Pincode, ${listing.location}'
//                     : 'Pincode, Palazhi, Calicut',
//                 style: GoogleFonts.poppins(
//                     fontSize: 13, color: Colors.black87),
//               ),
//             ],
//           ),
//           Container(
//             width: 42,
//             height: 42,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               border: Border.all(color: Colors.grey.shade300),
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                     color: Colors.black.withOpacity(0.06), blurRadius: 6),
//               ],
//             ),
//             child: const Icon(Icons.location_on, color: Colors.red, size: 22),
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── Registered Number ───────────────────────────────────────────────

//   Widget _buildRegisteredNumber() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: RichText(
//         text: TextSpan(
//           style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
//           children: [
//             const TextSpan(text: 'My Registered Number : '),
//             TextSpan(
//               text: '+91 8606449640',
//               style: GoogleFonts.poppins(
//                 color: Colors.black87,
//                 fontWeight: FontWeight.w600,
//                 fontSize: 13,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ─── Expiry Row ──────────────────────────────────────────────────────

//   Widget _buildExpiryRow() {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           RichText(
//             text: TextSpan(
//               style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
//               children: [
//                 const TextSpan(text: 'Expiring In : '),
//                 TextSpan(
//                   text: '10 Days',
//                   style: GoogleFonts.poppins(
//                     color: Colors.black87,
//                     fontWeight: FontWeight.w700,
//                     fontSize: 13,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           GestureDetector(
//             onTap: () {},
//             child: Text(
//               'Report Ad',
//               style: GoogleFonts.poppins(
//                 color: primaryColor,
//                 fontSize: 13,
//                 fontWeight: FontWeight.w500,
//                 decoration: TextDecoration.underline,
//                 decorationColor: primaryColor,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── Contact Owner Section ───────────────────────────────────────────


//   // ─── Ad Banner ───────────────────────────────────────────────────────


// }