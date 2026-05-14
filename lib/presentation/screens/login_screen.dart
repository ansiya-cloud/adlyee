import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/theme/colors.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_textbutton.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_textfield.dart';
import 'package:flutter_application_1/presentation/core/widgets/splash_base.dart';
import 'package:flutter_application_1/presentation/screens/otpScreen.dart';
import 'package:flutter_svg/svg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return SplashBase(
      bottomSheet: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Welcome Back!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            // Phone number field
         CustomTextfield(
  hintText: 'Enter Mobile Number',
  keyboardType: TextInputType.phone,
  //controller: _phoneController,
  maxLength: 10,
  prefixIcon: Container(
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text(
          '+91',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black87,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          width: 1,
          height: 20,
          color: const Color(0xFFE0E0E0),
        ),
      ],
    ),
  ),
),
            const SizedBox(height: 16),
            // Send OTP button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => 
                    const OtpScreen()
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E75B5),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Send OTP',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: CustomTextbutton(label: 'Continue as Guest',
               onPressed: (){
                 Navigator.pushReplacementNamed(context, '/home');
               }
               //go to gust screen
               )
            ),
          ],
        ),
      ),
    );
  }
}
