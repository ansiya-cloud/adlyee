import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_details_screen.dart';
import 'package:flutter_application_1/features/home/data/models/model.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_button.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_textfield.dart';
import 'package:flutter_svg/svg.dart';
 
void showSortFilterBottomSheet(BuildContext context, {ListingModel? listing}) {
  showModalBottomSheet(
    backgroundColor: Colors.transparent,
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      ),
    ),
    builder: (context) {
      return Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Sort & Find Fast",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            SvgPicture.asset(
              AppAssets.sort,
              width: 24,
              height: 24,
              color: Colors.black87,
            ),
            const SizedBox(height: 20),
            const CustomTextfield(
              hintText: 'Select date',
            ),
            const SizedBox(height: 12),
            const CustomTextfield(
              hintText: 'pincode',
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("cancel"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: 'Apply',
                    onPressed: () {
                      Navigator.pop(context);
                     
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}
