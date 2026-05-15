import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/app_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../domain/entities/listing_entity.dart';

class ListingCard extends StatelessWidget {
  final ListingEntity listing;

  const ListingCard({super.key, required this.listing});

Color _activityDotColor(ListingActivityStatus? status) {
  return switch (status) {
    ListingActivityStatus.active => Colors.green,
    ListingActivityStatus.expiringSoon => Colors.orange,
    ListingActivityStatus.expired => Colors.red,
    null => Colors.transparent,
  };
}


  @override
  Widget build(BuildContext context) {
    if (listing.isAd) return _AdCard();
    return _buildListingCard();
  }

  Widget _buildListingCard() {
    return Container(height :150,
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(clipBehavior: Clip.hardEdge,
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status + views
                Row(
                  children: [
                    Text(
                      listing.status == ListingStatus.viewed
                          ? 'Viewed'
                          : 'Unread',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        color: listing.status == ListingStatus.viewed
                            ? AppTheme.textSecondary
                            : AppTheme.primary,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                // Title
         Row(
  children: [
    Text(
      listing.title,
      style: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: AppTheme.textPrimary,
      ),
    ),

    if (listing.showActivityStatus) ...[
      const SizedBox(width: 6),

      Container(
        width: 8,
        height: 8,
        decoration: BoxDecoration(
          color: _activityDotColor(
            listing.activityStatus,
          ),
          shape: BoxShape.circle,
        ),
      ),
    ],
  ],
),
                const SizedBox(height: 4),
                // Date + views
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined,
                        size: 11, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      listing.date,
                      style: GoogleFonts.poppins(
                          fontSize: 10, color: AppTheme.textSecondary),
                    ),
                    const SizedBox(width: 20),
                    const Icon(Icons.remove_red_eye_outlined,
                        size: 11, color: AppTheme.textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      '${listing.views}',
                      style: GoogleFonts.poppins(
                          fontSize: 10, color: AppTheme.textSecondary),
                    ),
                    
                  ],
                ),
              Divider(
                    height: 20,
                    thickness: 1,
                    color: Colors.grey.withOpacity(0.2),
              ),
                //const SizedBox(height: 5),
                // Description
                Text(
                  listing.description,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    color: AppTheme.textSecondary,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                Divider(
                    height: 20,
                    thickness: 1,
                    color: Colors.grey.withOpacity(0.2),
                ),
                //const SizedBox(height: 8),
                // Location
                if (listing.location.isNotEmpty)
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 12, color: AppTheme.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          listing.location,
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: AppTheme.textSecondary,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          // Tag ribbon
          if (listing.tag != ListingTag.none)
          Positioned(
  top: 0,
  right: 0,
  child: _TagBadge(
    tag: listing.tag,
  ),
),
        ],
      ),
    );
  }
}

class _TagBadge extends StatelessWidget {
  final ListingTag tag;

  const _TagBadge({required this.tag});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      _tagImage(tag),
      width: 55,
      fit: BoxFit.contain,
    );
  }

  String _tagImage(ListingTag tag) {
    return switch (tag) {
      ListingTag.newTag =>
        'assets/images/svgs/green.svg',

      ListingTag.featured =>
        'assets/images/svgs/magenta.svg',

      ListingTag.urgent =>
        'assets/images/svgs/red.svg',

      // ListingTag.suitable =>
      //   'assets/ribbons/suitable.png',

      ListingTag.none =>
         '',
    };
  }
}



class _AdCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white54),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.campaign_outlined,
                  color: Colors.white, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              'Admin Can Post\nBanners In This Space.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 11,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}