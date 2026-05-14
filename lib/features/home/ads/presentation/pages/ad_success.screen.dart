import 'package:flutter/material.dart';

import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_svg/svg.dart';

class AdSuccessScreen extends StatefulWidget {
  final String adRef;

  const AdSuccessScreen({
    super.key,
    required this.adRef,
  });

  @override
  State<AdSuccessScreen> createState() => _AdSuccessScreenState();
}

class _AdSuccessScreenState extends State<AdSuccessScreen>
   {
  
@override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: ColorResources.primaryColor,
      body: Stack(
        children: [
            Positioned(
            top: 34,
            right: 0,
            child: Image.asset(
              AppAssets.onboardingBg, // your top-right decorative image
              width: 350, // adjust size as needed
              fit: BoxFit.fill,
            ),
          ),

              Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [  
                SvgPicture.asset(
                  AppAssets.clockOutline,
                  // width: 110,
                  // height: 220,
                  fit: BoxFit.contain,
                ),
              
                const SizedBox(height: 16),
                      Text(
                    'Ad Ref : ${widget.adRef}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                
                const SizedBox(height: 10),

                // Title
                const Text(
                  'Ad Submitted Successfully! 🎉',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                // Subtitle 1
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Thank you for posting. Your Ad is now under review by our team.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Subtitle 2
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'Please check submission history to get updates about the status of your Ad.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.5,
                    ),
                  ),
                ),

                
              ],
            ),
          ),
          // ── Background ───────────────────────────────────────────
        
         
          // ── Content ──────────────────────────────────────────────
          SafeArea(
            child: Column(
              children: [
                const Spacer(flex: 2),

               
                const SizedBox(height: 32),

                // Ad Ref
         

              const Spacer(flex: 2),

               //Bottom Buttons
           _buildBottomButtons(context),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── Ray Background ─────────────────────────────────────────────────

  

  // ─── Clock Icon ─────────────────────────────────────────────────────

 

  

  // ─── Bottom Buttons ─────────────────────────────────────────────────

  Widget _buildBottomButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          // Back to Home
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/main');
                // Pop to root / home
                //Navigator.of(context).popUntil((route) => route.isFirst);
              },
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: const BorderSide(color: Colors.white, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Back to Home',
                style: TextStyle(fontSize: 15),
              ),
            ),
          ),
          const SizedBox(width: 16),

          // Post Another
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // Pop back to Post Your Ad screen


                Navigator.pushNamed(context,'/postAdd');
                // Navigator.of(context).popUntil(
                  
                //   (route) => route.settings.name == '/post-ad',
                // );
                // Or simply: Navigator.pop(context); Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF3578C7),
                padding: const EdgeInsets.symmetric(vertical: 16),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'Post Another',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300),
              ),
            ),
          ),
        ],
      ),
    );
  }
}





