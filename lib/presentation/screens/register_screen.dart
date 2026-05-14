import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_button.dart';
import 'package:flutter_application_1/presentation/core/widgets/splash_base.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    return SplashBase(
      bottomSheet: Container(
         margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Enter Your Details!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Name field
            TextFormField(
              decoration: InputDecoration(
                hintText: 'Name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Email field
            TextFormField(
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                hintText: 'Email',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Pincode field
            TextFormField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Pincode',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Confirm button
             CustomButton(
                label: 'Confirm',
                onPressed: () => Navigator.pushReplacementNamed(context, '/main'),
              ),
            
              
            
          ],
        ),
      ),
    );
  }
}
