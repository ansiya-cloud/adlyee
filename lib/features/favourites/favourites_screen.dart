import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_screen.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

enum InterestStatus { suitable, notSuitable, contactAgain, none }

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  static const primaryColor = Color(0xFF2D6DA8);
  static const bgColor = Color(0xFFF2F4F8);

  int selectedTab = 0;
  final List<String> tabs = ['Favourites', 'Interests', 'Viewed'];

  String? selectedCategory;
  String? selectedSort = 'Latest';
  String? selectedFilter = 'Featured';

  final List<String> categories = ['Real Estate', 'Vehicles', 'Electronics'];
  final List<String> sortOptions = ['Latest', 'Oldest', 'Popular'];
  final List<String> filterOptions = ['Featured', 'Urgent', 'Regular'];

  // ─── Helpers ──────────────────────────────────────────────────────────

  Color _dotColor(ListingStatus status) => switch (status) {
        ListingStatus.viewed => Colors.green,
        ListingStatus.unread => Colors.orange,
        _ => Colors.red,
      };

  InterestStatus _mockInterestStatus(int index) => switch (index % 4) {
        0 => InterestStatus.suitable,
        1 => InterestStatus.suitable,
        2 => InterestStatus.contactAgain,
        3 => InterestStatus.notSuitable,
        _ => InterestStatus.suitable,
      };

  (String, Color) _interestConfig(InterestStatus status) => switch (status) {
        InterestStatus.suitable => ('Suitable', Colors.green),
        InterestStatus.notSuitable => ('Not Suitable', Colors.red),
        InterestStatus.contactAgain => ('Contact Again', Colors.orange),
        InterestStatus.none => ('', Colors.transparent),
      };

  (String, Color) _statusConfig(ListingStatus status) => switch (status) {
        ListingStatus.viewed => ('Viewed', Colors.grey),
        ListingStatus.unread => ('Unread', primaryColor),
        _ => ('', Colors.transparent),
      };

  // ─── Build ────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearchBar(),
                    const SizedBox(height: 16),
                    _buildTabSelector(),
                    const SizedBox(height: 16),
                    _buildFilterRow(),
                    const SizedBox(height: 12),
                    BlocBuilder<FavouriteBloc, FavouriteState>(
                      builder: (context, state) {
                        final items = state is FavouriteUpdated
                            ? state.favourites
                            : <ListingEntity>[];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildResultsCount(items.length),
                            const SizedBox(height: 12),
                            items.isEmpty
                                ? _buildEmptyState()
                                : _buildGrid(items),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
     // bottomNavigationBar: _buildBottomNavBar(),
     // floatingActionButton: _buildFAB(),
      //floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }

  // ─── Search Bar ───────────────────────────────────────────────────────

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

  // ─── Tab Selector ─────────────────────────────────────────────────────

  Widget _buildTabSelector() {
    return Row(
      children: List.generate(tabs.length, (i) {
        final isSelected = selectedTab == i;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedTab = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: i < tabs.length - 1 ? 10 : 0),
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                color: isSelected
                    ? primaryColor
                    : const Color(0xFFDDE6F5),
                borderRadius: BorderRadius.circular(30),
              ),
              alignment: Alignment.center,
              child: Text(
                tabs[i],
                style: GoogleFonts.poppins(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  // ─── Filter Row ───────────────────────────────────────────────────────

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
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ─── Results Count ────────────────────────────────────────────────────

  Widget _buildResultsCount(int count) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '$count Results',
        style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
      ),
    );
  }

  // ─── Empty State ──────────────────────────────────────────────────────

  Widget _buildEmptyState() {
    final config = switch (selectedTab) {
      0 => (Icons.favorite_border, 'No Favourites Yet',
          'Tap the heart icon on any listing\nto save it here.'),
      1 => (Icons.thumb_up_alt_outlined, 'No Interests Yet',
          'Mark listings as interested\nto see them here.'),
      2 => (Icons.remove_red_eye_outlined, 'No Viewed Ads Yet',
          'Listings you view will\nappear here.'),
      _ => (Icons.inbox_outlined, 'Nothing Here', ''),
    };

    return SizedBox(
      height: 300,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(config.$1, size: 60, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              config.$2,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              config.$3,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Grid ─────────────────────────────────────────────────────────────

  Widget _buildGrid(List<ListingEntity> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return switch (selectedTab) {
          0 => _buildFavCard(item),           // Favourites
          1 => _buildInterestCard(item, index), // Interests
          2 => _buildViewedCard(item),          // Viewed
          _ => _buildFavCard(item),
        };
      },
    );
  }

  // ─── Shared Card Shell ────────────────────────────────────────────────

  Widget _buildCardShell({
    required ListingEntity item,
    required Widget topLabel,
    required VoidCallback onRemove,
  }) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          onTap: () {},
          child: Container(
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
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top label (varies per tab)
                topLabel,
                const SizedBox(height: 4),

                // Title + dot
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: _dotColor(item.status),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),

                // Date & Views
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined,
                        size: 12, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(item.date,
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: Colors.grey)),
                    const Spacer(),
                    const Icon(Icons.remove_red_eye_outlined,
                        size: 12, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text('${item.views}',
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: Colors.grey)),
                  ],
                ),
                Divider(
                    height: 14,
                    color: Colors.grey.withOpacity(0.2)),

                // Description
                Text(
                  item.description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                Divider(
                    height: 14,
                    color: Colors.grey.withOpacity(0.2)),

                // Location
                Row(
                  children: [
                    const Icon(Icons.location_on_outlined,
                        size: 12, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        item.location,
                        style: GoogleFonts.poppins(
                            fontSize: 11, color: Colors.grey),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        // Red X remove button
        Positioned(
          top: -8,
          right: -8,
          child: GestureDetector(
            onTap: onRemove,
            child: Container(
              width: 24,
              height: 24,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Favourites Card ──────────────────────────────────────────────────

  Widget _buildFavCard(ListingEntity item) {
    return _buildCardShell(
      item: item,
      topLabel: const SizedBox.shrink(), // no top label on favourites
      onRemove: () => _showRemoveConfirmation(context, item),
    );
  }

  // ─── Interests Card ───────────────────────────────────────────────────

  Widget _buildInterestCard(ListingEntity item, int index) {
    final status = _mockInterestStatus(index);
    final config = _interestConfig(status);

    return _buildCardShell(
      item: item,
      topLabel: Text(
        config.$1,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: config.$2,
        ),
      ),
      onRemove: () => _showRemoveConfirmation(context, item),
    );
  }

  // ─── Viewed Card ──────────────────────────────────────────────────────

  Widget _buildViewedCard(ListingEntity item) {
    final config = _statusConfig(item.status);

    return _buildCardShell(
      item: item,
      topLabel: Text(
        config.$1,
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: config.$2,
        ),
      ),
      onRemove: () => _showRemoveConfirmation(context, item),
    );
  }

  // ─── Remove Confirmation ──────────────────────────────────────────────

  void _showRemoveConfirmation(BuildContext context, ListingEntity item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle bar
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),

              Text(
                'Remove Ad',
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 10),

              Text(
                'Are You Sure To Remove This\nFrom Here?',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: Colors.grey,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 28),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(sheetContext),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.red,
                        side: const BorderSide(color: Colors.red),
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text('Cancel',
                          style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(sheetContext);
                        context
                            .read<FavouriteBloc>()
                            .add(FavouriteToggled(item));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: Text('Remove',
                          style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

 

  // ─── FAB ──────────────────────────────────────────────────────────────


}