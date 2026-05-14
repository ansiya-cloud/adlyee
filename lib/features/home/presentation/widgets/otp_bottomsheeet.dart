import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/core/widgets/otp_bottom_sheet.dart';

void showOtpBottomSheet(BuildContext context) {
    final otpController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => OtpBottomSheet(
        otpController: otpController,
        onConfirm: () {
          Navigator.pop(context);
          // TODO: navigate to logged-in home
        },
      ),
    );
  }