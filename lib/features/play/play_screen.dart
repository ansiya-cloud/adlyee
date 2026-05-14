import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_view.dart';
import 'package:flutter_application_1/features/home/data/models/model.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_application_1/features/home/presentation/pages/homescreen.dart';
//play screen
import 'package:flutter/material.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubmissionHistoryScreen extends StatefulWidget {
  const SubmissionHistoryScreen({super.key});

  @override
  State<SubmissionHistoryScreen> createState() =>
      _SubmissionHistoryScreenState();
}

class _SubmissionHistoryScreenState extends State<SubmissionHistoryScreen> {
  static const primaryColor = Color(0xFF2D6DA8);
  static const bgColor = Color(0xFFF2F4F8);

  String? selectedCategory;
  String? selectedSort = 'Latest';
  String? selectedFilter = 'Featured';

  final List<String> categories = ['Real Estate', 'Vehicles', 'Electronics'];
  final List<String> sortOptions = ['Latest', 'Oldest', 'Popular'];
  final List<String> filterOptions = ['Featured', 'Urgent', 'Regular'];

  // Mock submission history - replace with your actual data/BLoC
  final List<Map<String, dynamic>> submissions = [
    {
      'listing': const ListingModel(
        id: '1',
        title: 'Rent House',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 200,
        location: 'Palazhi, Calicut',
        tag: ListingTag.newTag,
        status: ListingStatus.viewed,
      ),
      'submissionStatus': 'Active',    // Active / Pending / Expired / Rejected
    },
    {
      'listing': const ListingModel(
        id: '2',
        title: 'Car For Sale',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 100,
        location: 'Pantheramkavu, Calicut',
        tag: ListingTag.featured,
        status: ListingStatus.unread,
      ),
      'submissionStatus': 'Pending',
    },
    {
      'listing': const ListingModel(
        id: '3',
        title: 'Job Opening',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '21 Jul 2025',
        views: 100,
        location: 'Cyberpark, Calicut',
        tag: ListingTag.none,
        status: ListingStatus.unread,
      ),
      'submissionStatus': 'Expired',
    },
    {
      'listing': const ListingModel(
        id: '4',
        title: 'Rent House',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 200,
        location: 'Palazhi, Calicut',
        tag: ListingTag.urgent,
        status: ListingStatus.unread,
      ),
      'submissionStatus': 'Rejected',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildFilterRow(),
            const SizedBox(height: 12),
            _buildResultsCount(),
            const SizedBox(height: 12),
           _buildList()
          ],
        ),
      ),
    );
  }

  // ─── AppBar ──────────────────────────────────────────────────────────

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: BackButton(
        color: Colors.black,
        onPressed: () => Navigator.pop(context),
      ),
      centerTitle: true,
      title: Text(
        'Submission History',
        style: GoogleFonts.poppins(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ─── Search Bar ──────────────────────────────────────────────────────

  Widget _buildSearchBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search',
                hintStyle: GoogleFonts.poppins(
                    color: Colors.grey, fontSize: 14),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const Icon(Icons.tune, color: Colors.grey, size: 20),
        ],
      ),
    );
  }

  // ─── Filter Row ──────────────────────────────────────────────────────

  Widget _buildFilterRow() {
    return Row(
      children: [
        Expanded(
          child: _buildDropdown(
            hint: 'Category',
            value: selectedCategory,
            items: categories,
            onChanged: (v) => setState(() => selectedCategory = v),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildDropdown(
            hint: 'Latest',
            value: selectedSort,
            items: sortOptions,
            onChanged: (v) => setState(() => selectedSort = v),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildDropdown(
            hint: 'Featured',
            value: selectedFilter,
            items: filterOptions,
            onChanged: (v) => setState(() => selectedFilter = v),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown({
    required String hint,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          hint: Text(hint,
              style: GoogleFonts.poppins(
                  color: Colors.black87, fontSize: 13)),
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Colors.black54, size: 18),
          items: items
              .map((e) =>
                  DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ─── Results Count ───────────────────────────────────────────────────

  Widget _buildResultsCount() {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '${submissions.length * 5} Results',
        style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
      ),
    );
  }

  // ─── Grid ────────────────────────────────────────────────────────────

  // ─── List (single column) ────────────────────────────────────────────

Widget _buildList() {
  return ListView.separated(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: submissions.length,
    separatorBuilder: (_, __) => const SizedBox(height: 12),
    itemBuilder: (context, index) => _buildCard(
      submissions[index]['listing'] as ListingEntity,
      submissions[index]['submissionStatus'] as String,
      index,
    ),
  );
}

  // ─── Submission Card ─────────────────────────────────────────────────

Widget _buildCard(ListingEntity item, String submissionStatus, int index) {
  return Stack(
    clipBehavior: Clip.none,
    children: [
      GestureDetector(
        // onTap: () => Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (_) => AddDetailsView(),
        //   ),
        // ),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title + status badge + dot
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    item.title,
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: _dotColor(item.status),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const Spacer(),

                  // Submission status badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: _statusColor(submissionStatus)
                          .withOpacity(0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: _statusColor(submissionStatus)
                            .withOpacity(0.4),
                      ),
                    ),
                    child: Text(
                      submissionStatus,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _statusColor(submissionStatus),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Date & Views
              Row(
                children: [
                  const Icon(Icons.calendar_today_outlined,
                      size: 12, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(item.date,
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: Colors.grey)),
                  const SizedBox(width: 16),
                  const Icon(Icons.remove_red_eye_outlined,
                      size: 12, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('${item.views}',
                      style: GoogleFonts.poppins(
                          fontSize: 11, color: Colors.grey)),
                ],
              ),
              Divider(height: 14, color: Colors.grey.withOpacity(0.2)),

              // Description
              Text(
                item.description,
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: Colors.black87,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              Divider(height: 14, color: Colors.grey.withOpacity(0.2)),

              // Location
              Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 12, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    item.location,
                    style: GoogleFonts.poppins(
                        fontSize: 11, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),

      // Tag ribbon
      // if (item.tag != ListingTag.none)
      //   Positioned(
      //     top: -0.5,
      //     right: -5,
      //     child: Transform.rotate(
      //       angle: 45 * 3.14159 / 180,
      //       child: _TagBadge(tag: item.tag),
      //     ),
      //   ),
    ],
  );
}

  // ─── Helpers ─────────────────────────────────────────────────────────

  Color _dotColor(ListingStatus status) {
    return switch (status) {
      ListingStatus.viewed => Colors.green,
      ListingStatus.unread => Colors.orange,
      _ => Colors.red,
    };
  }

  Color _statusColor(String status) {
    return switch (status) {
      'Active'   => Colors.green,
      'Pending'  => Colors.orange,
      'Expired'  => Colors.grey,
      'Rejected' => Colors.red,
      _          => Colors.blue,
    };
  }
}