import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/favourites/bloc/favourite_bloc.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_screen.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:flutter_application_1/features/home/presentation/widgets/login_bottomsheet.dart';
import 'package:flutter_application_1/features/home/presentation/widgets/otp_bottomsheeet.dart';
import 'package:flutter_application_1/features/home/presentation/widgets/sort_bottomsheet.dart';

import 'package:flutter_application_1/presentation/core/widgets/bottomnav.dart';
import 'package:flutter_application_1/presentation/core/widgets/filterchip_widget.dart';
import 'package:flutter_application_1/presentation/core/widgets/home_header.dart';
import 'package:flutter_application_1/presentation/core/widgets/login_bottom_sheet.dart';
import 'package:flutter_application_1/presentation/core/widgets/otp_bottom_sheet.dart';
import 'package:flutter_application_1/features/home/home/bloc/guest_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_application_1/features/home/presentation/widgets/listing_card.dart';

import 'package:flutter_application_1/features/home/data/models/model.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
// Add your screens here

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
        create: (context) => HomeBloc()..add(const HomeInitialized()),
        child: Scaffold(
          //backgroundColor:,
          body: Stack(children: [
            //header blue white
            Column(
              children: [
                const HomeHeader(),
                Expanded(
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF2E75B5), // rgba(46, 117, 181, 0.3)
                          Color(0xFF7FAAD0), // rgba(127, 170, 208, 0.827)
                          Color(0xFFD2E3F2), // #D2E3F2
                          Color(0xFFFFFFFF), // #FFFFFF
                        ],
                        stops: [0.0046, 0.0329, 0.0644, 0.1281],
                      ),
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //  const SizedBox(height: 160),

                          Padding(
                            padding: const EdgeInsets.only(
                              left: 16,
                            ),
                            child: Container(
                              height: 41,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(15)),
                              child: const TextField(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: 'Search',
                                  hintStyle: TextStyle(
                                      color: Colors.grey, fontSize: 14),
                                  prefixIcon: Icon(Icons.search,
                                      color: Colors.grey, size: 20),
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 11),
                                ),
                              ),
                            ),
                          ),
                          // Banner
                          Container(
                            margin: const EdgeInsets.all(16),
                            height: 170,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: SvgPicture.asset(
                                AppAssets.adsImage,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Filter row
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const FilterChipWidget(label: 'Category'),
                                const SizedBox(width: 8),
                                const FilterChipWidget(label: 'Latest'),
                                const SizedBox(width: 8),
                                const FilterChipWidget(label: 'Featured'),
                                const Spacer(),
                                GestureDetector(
                                  child: SvgPicture.asset(AppAssets.filter),
                                  onTap: () {
                                    showSortFilterBottomSheet(context,
                                        listing:
                                            ListingModel.getMockListings()[0]);
                                  },
                                )
                              ],
                            ),
                          ),

                          const SizedBox(height: 10),
                          const Padding(
                            padding: EdgeInsets.only(
                                top: 10, left: 13, bottom: 10, right: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Today',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300)),
                                Text('Total 100 results'),
                              ],
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 4,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.65,
                              ),
                              itemBuilder: (context, index) => GestureDetector(
                          onTap: () {
  bool isLoggedIn = true;
  if (isLoggedIn) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<FavouriteBloc>(), // ✅ pass existing bloc
          child: AdDetailsView(
            listing: ListingModel.getMockListings()[index],
          ),
        ),
      ),
    );
  } else {
    showLoginBottomSheet(context);
  }
},
                                child: ListingCard(
                                  listing:
                                      ListingModel.getMockListings()[index],
                                ),
                              ),
                            ),
                          ),

                          // Yesterday section
                          const Padding(
                            padding: EdgeInsets.only(
                                top: 20, left: 13, bottom: 10, right: 10),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Yesterday',
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w300)),
                                Text('Total 100 results'),
                              ],
                            ),
                          ),

                          // Yesterday's Cards grid - last 2 cards
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: 3,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 12,
                                mainAxisSpacing: 12,
                                childAspectRatio: 0.65,
                              ),
                              itemBuilder: (context, index) => GestureDetector(
                                // here

                                onTap: () {
  bool isLoggedIn = true;
  if (isLoggedIn) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<FavouriteBloc>(), // ✅ pass existing bloc
          child: AdDetailsView(
            listing: ListingModel.getMockListings()[index],
          ),
        ),
      ),
    );
  } else {
    showLoginBottomSheet(context);
  }
},

                                child: ListingCard(
                                 listing: ListingModel.getMockListings()[index + 4].copyWith(
  showActivityStatus: true,
  activityStatus: switch (index) {
      0 => ListingActivityStatus.active,
      1 => ListingActivityStatus.expiringSoon,
      2 => ListingActivityStatus.expired,
      _ => ListingActivityStatus.active,
    },
    
),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            // const HomeHeader(),
          ]),
        ));
  }
}
