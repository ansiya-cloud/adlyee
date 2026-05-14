import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_svg/svg.dart';

// class SplashScreen extends StatelessWidget {
//   const SplashScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Future.delayed(Duration(seconds: 2),
//     //  () {
//     //   Navigator.pushReplacement(
//     //     context,
//     //    MaterialPageRoute(builder: (_) => Otpscreen ()),
//     //   );
//     // });
//     return Scaffold(
//       backgroundColor: ColorResources.primaryColor,
//       body:Stack(children: [
//         Positioned(child:Image.asset(AppAssets.onboardingBg,fit:BoxFit.fill,height: 500,width: 300,),top: 10,right: 10),
//         Center(child: SvgPicture.asset(AppAssets.onboardingImg,height: 120,)),
//       ],)
        
          
          
//           //Center(child: SvgPicture.asset(AppAssets.adlyeeLogo)),

        
      
//     );
//   }
// }

import 'package:flutter/services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  //static const Color primaryColor = Color(0xFF2E75B5);

  @override
  void initState() {
    super.initState();

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
    );

    Future.delayed(const Duration(seconds: 3), () {
    
        Navigator.pushReplacementNamed(context, '/login');
      
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.primaryColor,
      body: Stack(
        fit: StackFit.expand,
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
                  AppAssets.onboardingImg,
                  width: 110,
                  height: 110,
                  fit: BoxFit.contain,
                ),
                const SizedBox(height: 16),
                const Text(
                  'Adlyee',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}