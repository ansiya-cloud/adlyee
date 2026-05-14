import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_svg/svg.dart';

class SplashBase extends StatefulWidget {
 final Widget bottomSheet;

  const SplashBase({super.key, required this.bottomSheet});

  @override
  State<SplashBase> createState() => _SplashBaseState();
}

class _SplashBaseState extends State<SplashBase> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.primaryColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            top: 40,
            right: 0,
            child: Image.asset(
              AppAssets.onboardingBg, // your top-right decorative image
              width: 350, // adjust size as needed
              fit: BoxFit.fill,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 70, ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SvgPicture.asset(
                  AppAssets.adlyeeLogo,
                  width: 110,
                  height: 110,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 16),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                    ),
                    children: [
                      TextSpan(text: 'Welcome To '),
                      TextSpan(
                        text: 'Adlyee',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,

            child: Padding(
              padding: const EdgeInsets.only(bottom: 18.0,left: 18,right: 18),
              child: Container(
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(18)),
                    color: ColorResources.white),
              
               // margin: const EdgeInsets.only(top: 32),
                width: 440,
                //wnt to make height adjustable

                height: widget.bottomSheet is SizedBox
                    ? (widget.bottomSheet as SizedBox).height
                    : null,
                child: widget.bottomSheet,
                //  child: const CircularProgressIndicator(),
              ),
            ),
          ),
          //
        ],
      ),
    );
  }
}
