import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/adPlay/model.dart';
import 'package:flutter_application_1/features/adPlay/screens/Listing_detail_screen.dart' hide AdStatus;
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_screen.dart';
import 'package:flutter_application_1/features/home/data/models/model.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_application_1/features/home/presentation/pages/homescreen.dart';
//play screen
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/adPlay/widget/show_filter_bottomsheet.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';


import 'package:flutter/material.dart';

// ─── Model ────────────────────────────────────────────────────────────────────



// ─── Screen ───────────────────────────────────────────────────────────────────

class SubmissionHistoryScreen extends StatefulWidget {
  const SubmissionHistoryScreen({super.key});

  @override
  State<SubmissionHistoryScreen> createState() =>
      _SubmissionHistoryScreenState();
}

class _SubmissionHistoryScreenState extends State<SubmissionHistoryScreen> {
  static const primaryColor = Color(0xFF2D6DA8);
  static const darkColor = Color(0xFF1A1A2E);

  final TextEditingController _searchController = TextEditingController();

  String? selectedCategory;
  String? selectedSort;
  String? selectedAdType;

  final List<String> categories = ['All', 'Real Estate', 'Vehicles', 'Electronics'];
  final List<String> sortOptions = ['Latest', 'Oldest'];
  final List<String> adTypeOptions = ['All', 'Featured', 'Regular', 'Urgent'];

  final List<AdSubmission> _allAds = [
    const AdSubmission(
      adRef: '0123456789',
      title: 'Rent House',
      date: '22 Jul 2025',
      views: 0,
      description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
      location: 'Palazhi, Calicut',
      interested: 0,
      status: AdStatus.pendingApproval,
    ),
    const AdSubmission(
      adRef: '0123456789',
      title: 'Rent House',
      date: '22 Jul 2025',
      views: 200,
      description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
      location: 'Palazhi, Calicut',
      interested: 50,
      status: AdStatus.active,
    ),
    const AdSubmission(
      adRef: '0123456789',
      title: 'Rent House',
      date: '22 Jul 2025',
      views: 200,
      description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
      location: 'Palazhi, Calicut',
      interested: 50,
      status: AdStatus.expiringSoon,
    ),
    const AdSubmission(
      adRef: '0123456789',
      title: 'Rent House',
      date: '22 Jul 2025',
      views: 200,
      description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
      location: 'Palazhi, Calicut',
      interested: 50,
      status: AdStatus.expired,
    ),
    const AdSubmission(
      adRef: '0123456789',
      title: 'Rent House',
      date: '22 Jul 2025',
      views: 0,
      description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
      location: 'Palazhi, Calicut',
      interested: 0,
      status: AdStatus.rejected,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildSearchBar(),
          const SizedBox(height: 12),
          _buildFilterRow(),
          const SizedBox(height: 8),
          _buildResultCount(),
          const SizedBox(height: 4),
          Expanded(child: _buildAdList()),
        ],
      ),
   
    );
  }

  // ─── AppBar ──────────────────────────────────────────────────────────

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      title: const Text(
        'Submission History',
        style: TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ─── Search Bar ───────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(12),
        ),
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search',
            hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
            prefixIcon: Icon(Icons.search, color: Colors.grey.shade500, size: 20),
            suffixIcon: IconButton(
              icon: const Icon(Icons.tune, color: Colors.black54, size: 20),
               onPressed: () {
    SortFilterBottomSheet.show(
      context,
      statusOptions: ['Active', 'Pending Approval', 'Expired', 'Rejected'],
      onApply: (date, status) {
        setState(() {
          // filter your list
          // e.g. filteredSubmissions = submissions.where(
          //   (s) => s['status'] == status
          // ).toList();
        });
      },
    );
  },
            ),
            border: InputBorder.none,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ),
    );
  }

  // ─── Filter Row ──────────────────────────────────────────────────────

  Widget _buildFilterRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: _buildFilterDropdown(
              value: selectedCategory,
              hint: 'Category',
              items: categories,
              onChanged: (val) => setState(() => selectedCategory = val),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildFilterDropdown(
              value: selectedSort,
              hint: 'Latest',
              items: sortOptions,
              onChanged: (val) => setState(() => selectedSort = val),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _buildFilterDropdown(
              value: selectedAdType,
              hint: 'Featured',
              items: adTypeOptions,
              onChanged: (val) => setState(() => selectedAdType = val),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          hint: Text(
            hint,
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Colors.black54, size: 18),
          items: items
              .map((e) => DropdownMenuItem(
                  value: e,
                  child: Text(e, style: const TextStyle(fontSize: 13))))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ─── Result Count ─────────────────────────────────────────────────────

  Widget _buildResultCount() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          '${_allAds.length} Results',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
      ),
    );
  }

  // ─── Ad List ──────────────────────────────────────────────────────────

Widget _buildAdList() {
  return ListView.separated(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    itemCount: _allAds.length,
    separatorBuilder: (_, __) => const SizedBox(height: 12),
    itemBuilder: (context, index) {
      final ad = _allAds[index];
      return GestureDetector(           // 👈 wrap here
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AdListDetailScreen(
                ad: AdDetail(
                  adRef: ad.adRef,
                  title: ad.title,
                  postedDate: ad.date,
                  views: ad.views,
                  description: ad.description,
                  imageUrls: [],              // pass your actual image list
                  location: ad.location,
                  pincode: 'Pincode',
                  regPhone: '+91 8606449640',
                  contactNumber: '+91 8606449640',
                  status: ad.status,
                 interestedPeople: ad.status == AdStatus.active
    ? [
        const InterestedPerson(
          name: 'Wade Warren',
          phone: '+91 8606449640',
          isOnline: true,
          hasWhatsApp: true,
        ),

        const InterestedPerson(
          name: 'Brooklyn Simmons',
          phone: '+91 9876543210',
          isOnline: false,
          hasWhatsApp: true,
        ),

        const InterestedPerson(
          name: 'Jacob Jones',
          phone: '+91 9123456780',
          isOnline: true,
          hasWhatsApp: false,
        ),

        const InterestedPerson(
          name: 'Jenny Wilson',
          phone: '+91 9988776655',
          isOnline: false,
          hasWhatsApp: true,
        ),

        const InterestedPerson(
          name: 'Kristin Watson',
          phone: '+91 8899776655',
          isOnline: true,
          hasWhatsApp: true,
        ),
      ]
    : [],
                ),
              ),
            ),
          );
        },
        child: _buildAdCard(ad),          // 👈 your existing card
      );
    },
  );
}

  // ─── Ad Card ──────────────────────────────────────────────────────────

  Widget _buildAdCard(AdSubmission ad) {
    final isDisabled =
        ad.status == AdStatus.expired || ad.status == AdStatus.rejected;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Ad Ref : ${ad.adRef}',
                style: TextStyle(
                  fontSize: 12,
                  color: isDisabled ? Colors.grey.shade400 : Colors.black54,
                ),
              ),
              _buildStatusBadge(ad.status),
            ],
          ),
          const SizedBox(height: 6),

          // Title
          Text(
            ad.title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDisabled ? Colors.grey.shade400 : Colors.black,
            ),
          ),
          const SizedBox(height: 6),

          // Date & Views
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.calendar_today_outlined,
                      size: 13,
                      color: isDisabled ? Colors.grey.shade400 : Colors.black54),
                  const SizedBox(width: 4),
                  Text(
                    ad.date,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDisabled ? Colors.grey.shade400 : Colors.black54,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.remove_red_eye_outlined,
                      size: 13,
                      color: isDisabled ? Colors.grey.shade400 : Colors.black54),
                  const SizedBox(width: 4),
                  Text(
                    '${ad.views}',
                    style: TextStyle(
                      fontSize: 12,
                      color: isDisabled ? Colors.grey.shade400 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),

          // Description
          Text(
            ad.description,
            style: TextStyle(
              fontSize: 13,
              color: isDisabled ? Colors.grey.shade400 : Colors.black54,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 8),

          // Location & Interested
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.location_on_outlined,
                      size: 13,
                      color: isDisabled ? Colors.grey.shade400 : Colors.black54),
                  const SizedBox(width: 4),
                  Text(
                    ad.location,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDisabled ? Colors.grey.shade400 : Colors.black54,
                    ),
                  ),
                ],
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 12,
                    color: isDisabled ? Colors.grey.shade400 : Colors.black54,
                  ),
                  children: [
                    const TextSpan(text: 'Interested : '),
                    TextSpan(
                      text: '${ad.interested}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isDisabled ? Colors.grey.shade400 : Colors.black,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ─── Status Badge ─────────────────────────────────────────────────────

  Widget _buildStatusBadge(AdStatus status) {
    final config = _statusConfig(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: config['bgColor'] as Color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        config['label'] as String,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: config['textColor'] as Color,
        ),
      ),
    );
  }

  Map<String, dynamic> _statusConfig(AdStatus status) {
    switch (status) {
      case AdStatus.pendingApproval:
        return {
          'label': 'Pending Approval',
          'bgColor': const Color(0xFFE8F0FB),
          'textColor': const Color(0xFF2D6DA8),
        };
      case AdStatus.active:
        return {
          'label': 'Active',
          'bgColor': const Color(0xFFE6F7EE),
          'textColor': const Color(0xFF27AE60),
        };
      case AdStatus.expiringSoon:
        return {
          'label': 'Expiring Soon',
          'bgColor': const Color(0xFFFFF3E8),
          'textColor': const Color(0xFFF4873A),
        };
      case AdStatus.expired:
        return {
          'label': 'Expired',
          'bgColor': const Color(0xFFFFE8E8),
          'textColor': const Color(0xFFE53935),
        };
      case AdStatus.rejected:
        return {
          'label': 'Rejected',
          'bgColor': const Color(0xFFFFE8E8),
          'textColor': const Color(0xFFE53935),
        };
    }
  }


}

// ─── Placeholder (remove if you already have PostAdScreen) ───────────────────

