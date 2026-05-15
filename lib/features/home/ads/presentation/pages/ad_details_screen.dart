import 'package:flutter/material.dart';

import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_owner_contact_screen.dart';
import 'package:flutter_application_1/features/home/domain/entities/dimensions.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_button.dart';
import 'package:flutter_application_1/presentation/core/widgets/small_button.dart';
import 'package:flutter_svg/svg.dart';

import 'package:google_fonts/google_fonts.dart';


class AdDetailsView extends StatefulWidget {
  final ListingEntity listing;

  const AdDetailsView({super.key, required this.listing});

  @override
  State<AdDetailsView> createState() => _AddDetailsViewState();
}

class _AddDetailsViewState extends State<AdDetailsView> {

  bool _showContactSection = false;
bool _isInterested = false;
bool _availableOnWhatsApp = true;

String _suitability = '';

  final PageController _pageController =
      PageController(viewportFraction: 0.88);
  int _currentPage = 0;
  bool _isFavourite = false;

  static const primaryColor = Color(0xFF2D6DA8);

  // Derive the activity status from the listing
  ListingActivityStatus? get _activityStatus => widget.listing.activityStatus;

  bool get _isExpired =>
      _activityStatus == ListingActivityStatus.expired;

  bool get _isExpiringSoon =>
      _activityStatus == ListingActivityStatus.expiringSoon;

  bool get _isActive =>
      _activityStatus == ListingActivityStatus.active ||
      _activityStatus == null;

  // Has images only when active (screen 1)
  bool get _hasImages => _isActive && widget.listing.tag != ListingTag.none;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(context),
              _buildAdRefRow(),
              const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
              _buildTitleSection(),
              const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
              const SizedBox(height: 16),
              _buildDescription(),

              // Skills + Other Info only shown when no images (screen 2 & 3)
              if (!_hasImages) ...[
                const SizedBox(height: 12),
                _buildSkillsSection(),
                const SizedBox(height: 12),
                _buildOtherInfoSection(),
              ],

              // Image carousel only for screen 1 (active + has images)
              if (_hasImages) ...[
                const SizedBox(height: 16),
                _buildImageCarousel(),
              ],

              const SizedBox(height: 20),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFEEEEEE),
                indent: 16,
                endIndent: 16,
              ),
              const SizedBox(height: 16),
              _buildLocationRow(),
              const SizedBox(height: 16),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFEEEEEE),
                indent: 16,
                endIndent: 16,
              ),
              const SizedBox(height: 16),
              _buildRegisteredNumber(),
              const SizedBox(height: 16),
              const Divider(
                height: 1,
                thickness: 1,
                color: Color(0xFFEEEEEE),
                indent: 16,
                endIndent: 16,
              ),
              const SizedBox(height: 16),
              _buildExpiryRow(),
              const SizedBox(height: 20),

              // Interested note + button only when NOT expired
              if (!_isExpired && !_isInterested)  ...[
                _buildInterestedNote(),
                const SizedBox(height: 16),
               _buildInterestedButton(),

if (_showContactSection) ...[
  const SizedBox(height: 20),

  _buildContactOwnerSection(),

  const SizedBox(height: 20),

  _buildSuitabilitySection(),
],

const SizedBox(height: 16),
              ],

              Padding(
                padding: const EdgeInsets.all(12.0),
                child: SvgPicture.asset(AppAssets.bannerAd),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // ─── Top Bar ─────────────────────────────────────────────────────────

  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child:
                const Icon(Icons.arrow_back, color: Colors.black, size: 22),
          ),
          const Spacer(),
          _circleButton(
            icon: _isFavourite ? Icons.favorite : Icons.favorite_border,
            onTap: () => setState(() => _isFavourite = !_isFavourite),
          ),
          const SizedBox(width: 10),
          _circleButton(
            icon: Icons.share_outlined,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _circleButton(
      {required IconData icon, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 44,
        height: 44,
        decoration: const BoxDecoration(
          color: primaryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  // ─── Ad Ref + Status Badge ───────────────────────────────────────────

  Widget _buildAdRefRow() {
    // Badge style per status
    final badgeConfig = switch (_activityStatus) {
      ListingActivityStatus.active => (
          Colors.green.shade50,
          Colors.green.shade300,
          Colors.green.shade700,
          'Active'
        ),
      ListingActivityStatus.expiringSoon => (
          const Color(0xFFFFF3E0),
          Colors.orange.shade300,
          Colors.orange.shade800,
          'Expiring Soon'
        ),
      ListingActivityStatus.expired => (
          const Color(0xFFFFEBEE),
          Colors.red.shade300,
          Colors.red.shade700,
          'Expired'
        ),
      null => (
          Colors.green.shade50,
          Colors.green.shade300,
          Colors.green.shade700,
          'Active'
        ),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                  fontSize: 13, color: Colors.black54),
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
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: badgeConfig.$1,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: badgeConfig.$2),
            ),
            child: Text(
              badgeConfig.$4,
              style: GoogleFonts.poppins(
                color: badgeConfig.$3,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Title Section ───────────────────────────────────────────────────

  Widget _buildTitleSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    Text(
                      widget.listing.title,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    // Only show tags when NOT expired
                    if (!_isExpired && widget.listing.tag != ListingTag.none)
                      _tagPill(widget.listing.tag),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Row(
                children: [
                  const Icon(Icons.remove_red_eye_outlined,
                      size: 15, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.listing.views}',
                    style: GoogleFonts.poppins(
                        fontSize: 13, color: Colors.black87),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          RichText(
            text: TextSpan(
              style: GoogleFonts.poppins(
                  fontSize: 13, color: Colors.black54),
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

  Widget _tagPill(ListingTag tag) {
    final config = switch (tag) {
      ListingTag.newTag => (Colors.green, 'New'),
      ListingTag.featured => (const Color(0xFF9C27B0), 'Featured'),
      ListingTag.urgent => (Colors.red, 'Urgent'),
      ListingTag.none => (Colors.transparent, ''),
    };

    if (config.$1 == Colors.transparent) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: config.$1,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        config.$2,
        style: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ─── Description ─────────────────────────────────────────────────────

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        widget.listing.description,
        style: GoogleFonts.poppins(
          fontSize: 14,
          color: Colors.black87,
          height: 1.65,
        ),
      ),
    );
  }

  // ─── Skills (screen 2 & 3 only) ──────────────────────────────────────

  Widget _buildSkillsSection() {
    // Replace with listing.skills if your model has it
    const skills = ['Communication', 'Adobe Suites', 'Problem Solving'];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Skills :',
              style: GoogleFonts.poppins(
                  fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 4),
          ...skills.map(
            (s) => Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(s,
                  style: GoogleFonts.poppins(
                      fontSize: 14, color: Colors.black87)),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Other Info (screen 2 & 3 only) ──────────────────────────────────

  Widget _buildOtherInfoSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Other Info :',
              style: GoogleFonts.poppins(
                  fontSize: 14, color: Colors.black87)),
          const SizedBox(height: 4),
          Text(
            'Lorem Ipsum Is Simply Dummy Text Of The Printing '
            'And Typesetting Industry. Lorem Ipsum Has Been '
            'The Industry\'s Standard Dummy Text Ever Since The 1500s',
            style: GoogleFonts.poppins(
                fontSize: 14, color: Colors.black87, height: 1.6),
          ),
        ],
      ),
    );
  }

  // ─── Image Carousel (screen 1 only) ──────────────────────────────────

  Widget _buildImageCarousel() {
    // Replace with listing.images
    final images = ['img1', 'img2', 'img3'];

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: _pageController,
            itemCount: images.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey.shade300,
                ),
                clipBehavior: Clip.hardEdge,
                // Replace with: Image.network(images[index], fit: BoxFit.cover)
                child: const Icon(Icons.image,
                    size: 50, color: Colors.white54),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            images.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _currentPage ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == _currentPage
                    ? primaryColor
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Location ────────────────────────────────────────────────────────

  Widget _buildLocationRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                widget.listing.location.isNotEmpty
                    ? widget.listing.location
                    : 'Pincode, Palazhi, Calicut',
                style: GoogleFonts.poppins(
                    fontSize: 13, color: Colors.black87),
              ),
            ],
          ),
          GestureDetector(
            onTap: () {},
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.grey.shade300),
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 6),
                ],
              ),
              child: const Icon(Icons.location_on,
                  color: Colors.red, size: 22),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Registered Number ───────────────────────────────────────────────

  Widget _buildRegisteredNumber() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: RichText(
        text: TextSpan(
          style:
              GoogleFonts.poppins(fontSize: 13, color: Colors.black54),
          children: [
            const TextSpan(text: 'My Registered Number : '),
            TextSpan(
              text: '+91 8606449640',
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Expiry Row ──────────────────────────────────────────────────────

  Widget _buildExpiryRow() {
    // Expired shows red "Ad is Expired" text instead
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_isExpired)
            Text(
              'Ad is Expired',
              style: GoogleFonts.poppins(
                color: Colors.red,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            )
          else
            RichText(
              text: TextSpan(
                style: GoogleFonts.poppins(
                    fontSize: 13, color: Colors.black54),
                children: [
                  const TextSpan(text: 'Expiring In : '),
                  TextSpan(
                    text: _isExpiringSoon ? '2 Days' : '10 Days',
                    style: GoogleFonts.poppins(
                      color: _isExpiringSoon
                          ? Colors.red
                          : Colors.black87,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          GestureDetector(
            onTap: () {},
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

  // ─── Interested Note (hidden when expired) ────────────────────────────

  Widget _buildInterestedNote() {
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

  // ─── I Am Interested Button (hidden when expired) ────────────────────
Widget _buildInterestedButton() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _showContactSection = true;
            
          });
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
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



  Widget _buildContactOwnerSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact the Ad owner',
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          // Available on WhatsApp
          Row(
            children: [
              Text('Available on WhatsApp?',
                  style: GoogleFonts.poppins(
                      fontSize: 13, color: Colors.black87)),
              const Spacer(),
              _radioOption('Yes', _availableOnWhatsApp, () {
                setState(() => _availableOnWhatsApp = true);
              }),
              const SizedBox(width: 16),
              _radioOption('No', !_availableOnWhatsApp, () {
                setState(() => _availableOnWhatsApp = false);
              }),
            ],
          ),
          const SizedBox(height: 16),

          // Owner contact card
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                // Avatar
                const CircleAvatar(
                  radius: 22,
                 
  backgroundImage: AssetImage(
    AppAssets.profileImage,
  ),

                  // Replace with: backgroundImage: NetworkImage(ownerAvatarUrl)
                ),
                const SizedBox(width: 12),

                // Name + number
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Wade Warren',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      Text(
                        '+91 8606449640',
                        style: GoogleFonts.poppins(
                            fontSize: 12, color: Colors.black54),
                      ),
                    ],
                  ),
                ),

                // WhatsApp button
                GestureDetector(
                  onTap: () {},
                  child:  SvgPicture.asset(AppAssets.whatsapp),
                ),
                const SizedBox(width: 8),

                // Call button
                Padding(
                  padding: const EdgeInsets.only(top: 5.0),
                  child: GestureDetector(
                    onTap: () {},
                    child:  SvgPicture.asset(AppAssets.call),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _radioOption(String label, bool selected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? primaryColor : Colors.grey.shade400,
                width: 2,
              ),
            ),
            child: selected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 6),
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: Colors.black87)),
        ],
      ),
    );
  }

  // ─── Suitability Section ─────────────────────────────────────────────

  Widget _buildSuitabilitySection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"This Ad is listed in your interested list"',
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: Colors.black87,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _suitabilityOption('Suitable'),
              const SizedBox(width: 16),
              _suitabilityOption('Contact Again'),
              const SizedBox(width: 16),
              _suitabilityOption('Not Suitable'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _suitabilityOption(String label) {
    final isSelected = _suitability == label;
    return GestureDetector(
      onTap: () => setState(() => _suitability = label),
      child: Row(
        children: [
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? primaryColor : Colors.grey.shade400,
                width: 2,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: primaryColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  )
                : null,
          ),
          const SizedBox(width: 6),
          Text(label,
              style: GoogleFonts.poppins(
                  fontSize: 12, color: Colors.black87)),
        ],
      ),
    );
  }

  // ─── Ad Banner ───────────────────────────────────────────────────────


}