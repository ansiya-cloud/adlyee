// favourite_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/favourites/screens/widgets/remove_fav_bottomsheet.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_view.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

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

  Color _dotColor(ListingStatus status) {
    return switch (status) {
      ListingStatus.viewed => Colors.green,
      ListingStatus.unread => Colors.orange,
      _ => Colors.red,
    };
  }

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
                    // ✅ BlocBuilder drives the list
                    BlocBuilder<FavouriteBloc, FavouriteState>(
                      builder: (context, state) {
                        final favourites = state is FavouriteUpdated
                            ? state.favourites
                            : <ListingEntity>[];

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildResultsCount(favourites.length),
                            const SizedBox(height: 12),
                            favourites.isEmpty
                                ? _buildEmptyState()
                                : _buildGrid(favourites),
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

    );
  }

  // ─── Search Bar ────────────────────────────────────────────────────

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

  // ─── Tab Selector ──────────────────────────────────────────────────

  Widget _buildTabSelector() {
    return Row(
      children: List.generate(tabs.length, (i) {
        final isSelected = selectedTab == i;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedTab = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin:
                  EdgeInsets.only(right: i < tabs.length - 1 ? 10 : 0),
              padding: const EdgeInsets.symmetric(vertical: 13),
              decoration: BoxDecoration(
                color: isSelected
                    ? primaryColor
                    : const Color(0xFFDDE6F5),
                borderRadius: BorderRadius.circular(15),
              ),
              alignment: Alignment.center,
              child: Text(
                tabs[i],
                style: GoogleFonts.poppins(
                  color:
                      isSelected ? Colors.white : Colors.black87,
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

  // ─── Filter Row ────────────────────────────────────────────────────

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
        borderRadius: BorderRadius.circular(15),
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
                  DropdownMenuItem(value: e, child: Text(e,style: TextStyle(fontSize:15,fontWeight: FontWeight.w300 ),)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ─── Results Count ─────────────────────────────────────────────────

  Widget _buildResultsCount(int count) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '$count Results',
        style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13),
      ),
    );
  }

  // ─── Empty State ───────────────────────────────────────────────────

  Widget _buildEmptyState() {
    return SizedBox(
      height: 300,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border,
                size: 60, color: Colors.grey.shade300),
            const SizedBox(height: 16),
            Text(
              'No Favourites Yet',
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the heart icon on any listing\nto save it here.',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                  fontSize: 13, color: Colors.grey.shade400),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Grid ──────────────────────────────────────────────────────────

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
      itemBuilder: (context, index) =>
          _buildFavCard(items[index]),
    );
  }

  // ─── Favourite Card ────────────────────────────────────────────────

  Widget _buildFavCard(ListingEntity item) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        GestureDetector(
          // onTap: () => Navigator.push(
          //   context,
          //   MaterialPageRoute(
          //     builder: (_) => BlocProvider.value(
          //       value: context.read<FavouriteBloc>(),
          //       child: AddDetailsView(listing: ),
          //     ),
          //   ),
          // ),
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
                   // const SizedBox(width: 2),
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

        // ✅ Red X — removes from favourites via BLoC
        Positioned(
          top: -1,
          right: -1,
          child: GestureDetector(
            onTap: () => showRemoveConfirmation(context, item), 

//showRemoveConfirmation(context, item),

            child: Container(
              width: 25,
              height: 25,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close,
                  size: 14, color: Colors.white),
            ),
          ),
        ),
      ],
    );
  }

  // ─── Bottom Nav ────────────────────────────────────────────────────



 
}