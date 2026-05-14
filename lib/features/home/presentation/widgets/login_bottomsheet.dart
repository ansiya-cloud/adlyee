  import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/features/home/presentation/widgets/otp_bottomsheeet.dart';
import 'package:flutter_application_1/presentation/core/widgets/login_bottom_sheet.dart';

void showLoginBottomSheet(BuildContext context) {
    final phoneController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LoginBottomSheet(
        phoneController: phoneController,
        onSendOtp: () {
          Navigator.pop(context);
          showOtpBottomSheet(context);
        },
      ),
    );
  }