import 'package:flutter/material.dart';

import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/home/domain/entities/dimensions.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_button.dart';
import 'package:flutter_application_1/presentation/core/widgets/small_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/features/home/data/models/model.dart';
import 'package:flutter_svg/svg.dart';
import '../bloc/add_details_bloc.dart';
import 'package:carousel_slider/carousel_slider.dart';

//

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddDetailsView extends StatefulWidget {
  final ListingModel listing;

  const AddDetailsView({super.key, required this.listing});

  @override
  State<AddDetailsView> createState() => _ListingDetailScreenState();
}

class _ListingDetailScreenState extends State<AddDetailsView> {
  final PageController _imagePageController =
      PageController(viewportFraction: 0.88);
  final PageController _adPageController = PageController();
  int _currentImagePage = 0;
  int _currentAdPage = 0;
 

  // Mock images - replace with listing.images
  final List<String> _images = ['img1', 'img2', 'img3', 'img4'];
  final int _adCount = 3;

  static const primaryColor = Color(0xFF2D6DA8);

  @override
  Widget build(BuildContext context) {
    final listing = widget.listing;

    return BlocBuilder<FavouriteBloc, FavouriteState>(
      builder: (context, favState) {

             final isFav = context
            .read<FavouriteBloc>()
            .isFavourite(widget.listing.id);

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTopBar(context,isFav),
                  _buildDivider(),
                  _buildAdRefRow(),
                  _buildDivider(),
                  _buildTitleSection(listing),
                  _buildDivider(),
                  _buildDescriptionSection(listing),
                  const SizedBox(height: 16),
                  _buildImageCarousel(),
                  const SizedBox(height: 16),
                  _buildDivider(),
                  _buildLocationRow(listing),
                  _buildDivider(),
                  _buildRegisteredNumber(),
                  _buildDivider(),
                  _buildExpiryRow(),
                  _buildDivider(),
                  _buildInterestNote(),
                  const SizedBox(height: 16),
                  _buildInterestedButton(),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SvgPicture.asset(AppAssets.bannerAd),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ─── Top Bar ──────────────────────────────────────────────────────────

  Widget _buildTopBar(BuildContext context ,bool isFav) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: SvgPicture.asset(AppAssets.arrowLeft),
          ),
          const Spacer(),
          // Favourite button
          GestureDetector(
          onTap: () {
              context
                  .read<FavouriteBloc>()
                  .add(FavouriteToggled(widget.listing));
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,

                //chnge
              ),
              child: Icon(
                isFav ? Icons.favorite : Icons.favorite_border,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Share button
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(AppAssets.share),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Ad Ref Row ───────────────────────────────────────────────────────

  Widget _buildAdRefRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
              children: const [
                TextSpan(text: 'Ad Ref : '),
                TextSpan(
                  text: '0123456789',
                  style: TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.shade300),
            ),
            child: Text(
              'Active',
              style: GoogleFonts.poppins(
                color: Colors.green.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Title Section ────────────────────────────────────────────────────

  Widget _buildTitleSection(ListingEntity listing) {
    final tagColors = {
      ListingTag.newTag: Colors.green,
      ListingTag.featured: Colors.purple,
      ListingTag.urgent: Colors.red,
      ListingTag.suitable: Colors.orange,
    };

    final tagLabels = {
      ListingTag.newTag: 'New',
      ListingTag.featured: 'Featured',
      ListingTag.urgent: 'Urgent',
      ListingTag.suitable: 'Suitable',
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + tags + views
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Text(
                      listing.title,
                      style: GoogleFonts.poppins(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    // Show all tags (mock: show newTag + urgent)
                    if (listing.tag != ListingTag.none)
                      _buildTagPill(
                        tagLabels[listing.tag] ?? '',
                        tagColors[listing.tag] ?? Colors.grey,
                      ),
                    // Extra tag example - remove if not needed
                    if (listing.tag == ListingTag.newTag)
                      _buildTagPill('Urgent', Colors.red),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Row(
                children: [
                  const Icon(Icons.remove_red_eye_outlined,
                      size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${listing.views}',
                    style: GoogleFonts.poppins(
                        fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),

          // Posted date
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
              children: const [
                TextSpan(text: 'Posted : '),
                TextSpan(
                  text: '22 Jul 2025 | 10:00 AM',
                  style: TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagPill(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ─── Description ──────────────────────────────────────────────────────

  Widget _buildDescriptionSection(ListingEntity listing) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        listing.description.length < 100
            ? 'Lorem Ipsum Is Simply Dummy Text Of The Printing And Typesetting Industry. Lorem Ipsum Has Been The Industry\'s Standard Dummy Text Ever Since The 1500s, When An Unknown Printer Took A Galley Of Type And Scrambled It To Make A Type Specimen Book. Scrambled It To Make A Type When An Unknown Printer Took A Galley Of Type And Scrambled It To Make A Type Specimen Book. Scrambled It To Make A Type'
            : listing.description,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          height: 1.7,
        ),
      ),
    );
  }

  // ─── Image Carousel ───────────────────────────────────────────────────

  Widget _buildImageCarousel() {
    return Column(
      children: [
        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _imagePageController,
            itemCount: _images.length,
            onPageChanged: (i) => setState(() => _currentImagePage = i),
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade300,
                ),
                clipBehavior: Clip.hardEdge,
                child: const Center(
                  // Replace with: Image.network(listing.images[index], fit: BoxFit.cover)
                  child: Icon(Icons.image, size: 60, color: Colors.white54),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        _buildDots(_currentImagePage, _images.length),
      ],
    );
  }

  // ─── Location Row ─────────────────────────────────────────────────────

  Widget _buildLocationRow(ListingEntity listing) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 8),
              Text(
                listing.location.isEmpty
                    ? 'Pincode, Palazhi, Calicut'
                    : listing.location,
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.black87),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {
              // Open Google Maps
            },
            child: SvgPicture.asset(AppAssets.googlemap),
          ),
        ],
      ),
    );
  }

  // ─── Registered Number ────────────────────────────────────────────────

  Widget _buildRegisteredNumber() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: RichText(
        text: TextSpan(
          style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
          children: const [
            TextSpan(text: 'My Registered Number : '),
            TextSpan(
              text: '+91 8606449640',
              style:
                  TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Expiry Row ───────────────────────────────────────────────────────

  Widget _buildExpiryRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
              children: [
                const TextSpan(text: 'Expiring In : '),
                TextSpan(
                  text: '10 Days',
                  style: GoogleFonts.poppins(
                    color: Colors.black87,
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, '/report');
            },
            child: Text(
              'Report Ad',
              style: GoogleFonts.poppins(
                color: primaryColor,
                fontSize: 13,
                fontWeight: FontWeight.w500,
                decoration: TextDecoration.underline,
                decorationColor: primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Interest Note ────────────────────────────────────────────────────

  Widget _buildInterestNote() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        'Your number will be shared with the Ad poster if you are interested.',
        style: GoogleFonts.poppins(
          fontSize: 13,
          color: Colors.black54,
          fontStyle: FontStyle.italic,
          height: 1.5,
        ),
      ),
    );
  }

  // ─── Interested Button ────────────────────────────────────────────────

  Widget _buildInterestedButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: Text(
            'I Am Interested!',
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  // ─── Dots Indicator ───────────────────────────────────────────────────

  Widget _buildDots(int currentPage, int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == currentPage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 16 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive ? primaryColor : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  // ─── Divider ──────────────────────────────────────────────────────────

  Widget _buildDivider() {
    return Divider(height: 1, thickness: 1, color: Colors.grey.shade200);
  }
}
