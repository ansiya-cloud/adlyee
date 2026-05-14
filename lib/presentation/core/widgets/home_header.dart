import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: ColorResources.primaryColor,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 16,
        right: 16,
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              children: [
              SvgPicture.asset(
                    AppAssets.menu,
                  
                    fit: BoxFit.contain,
                  ),
                
                const SizedBox(width: 10),
               SvgPicture.asset(AppAssets.adlyeeLogoSmall),
                const SizedBox(width: 6),
                
                const Spacer(),
               SvgPicture.asset(AppAssets.notification)
              ],
            ),
            const SizedBox(height: 19,),
            const Align(alignment: Alignment.topLeft,
              child: Text('Adlyee',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                SvgPicture.asset(AppAssets.location),
                const SizedBox(width: 4),
                const Text('Palazhi, Calicut',
                    style: TextStyle(color: Colors.white70, fontSize: 15)),
                const Icon(Icons.keyboard_arrow_down,
                    color: Colors.white70, size: 18),
                const Spacer(),
                const Text('English',
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                const Icon(Icons.keyboard_arrow_down,
                    color: Colors.white70, size: 18),
              ],
            ),
            //const SizedBox(height: 5),

            // Container(fs
            //   height: 41,
            //   decoration: BoxDecoration(
            //       color: Colors.white,
            //       borderRadius: BorderRadius.circular(15)),
            //   child: const TextField(
            //     decoration: InputDecoration( 
                  
            //       hintText: 'Search',
            //       hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
            //       prefixIcon:
            //           Icon(Icons.search, color: Colors.grey, size: 20),
               
            //       contentPadding: EdgeInsets.symmetric(vertical: 11),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}