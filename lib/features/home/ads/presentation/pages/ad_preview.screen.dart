import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_success.screen.dart';
import 'package:flutter_application_1/presentation/core/widgets/custom_outlined_button.dart';
import 'package:flutter_svg/svg.dart';

class AdPreviewScreen extends StatelessWidget {
  final String adRef;
  final String title;
  final List<String> tags; // ['New', 'Argent']
  final String status;     // 'Active'
  final int views;
  final String postedDate;
  final String description;
  final List<String> images; // image paths or URLs
  final String location;
  final String alternateNumber;
  final String contactNumber;
  final String expiringIn;
  final double payAmount;

  const AdPreviewScreen({
    super.key,
    required this.adRef,
    required this.title,
    required this.tags,
    required this.status,
    required this.views,
    required this.postedDate,
    required this.description,
    required this.images,
    required this.location,
    required this.alternateNumber,
    required this.contactNumber,
    required this.expiringIn,
    required this.payAmount,
  });

  static const primaryColor = Color(0xFF2D6DA8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(context),
      //bottomNavigationBar: _buildBottomBar(context),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Divider(height: 2, 
              thickness: 1, color: Color(0xFFEEEEEE)),
              _buildAdRefRow(),
              const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTitleRow(),
                    const SizedBox(height: 6),
                    _buildPostedDate(),
                    const SizedBox(height: 12),
                    _buildDescription(),
                    const SizedBox(height: 16),
                    Image.asset(AppAssets.frame1),
                    Divider(),
                    // _buildImageCarousel(),
                    const SizedBox(height: 5),
                    _buildLocationRow(),
                    const Divider(height:15, color: Color(0xFFEEEEEE)),
                    _buildInfoRow('Alternate Number :', alternateNumber),
                    const SizedBox(height: 8),
                    _buildInfoRow('Contact Number :', contactNumber),
                    const Divider(height: 24, color: Color(0xFFEEEEEE)),
                    _buildExpiryRow(context),
//bottom
  //  boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.06),
  //           blurRadius: 10,
  //           offset: const Offset(0, -2),
  //         ),
  //       ],
                    Padding(
                      padding: const EdgeInsets.only(top: 15.0),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomOutlinedButton(
                              onPressed: () => Navigator.pop(context),
                            
                               borderColor: const Color.fromARGB(255, 246, 247, 248),
                                textColor: primaryColor,
                        borderRadius: 20,
                               text: 'Edit',
                      
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdSuccessScreen(
          adRef: adRef, // pass the adRef from preview screen
        ),
      ),
    );
  },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10)),
                              ),
                              child: Text(
                                'Pay ₹${payAmount.toStringAsFixed(0)}',
                                style: const TextStyle(
                                    fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── AppBar ────────────────────────────────────────────────────────

  AppBar _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: BackButton(
        color: Colors.black,
        onPressed: () => Navigator.pop(context),
      ),
      centerTitle: true,
      title: const Text(
        'Preview of your Ad',
        style: TextStyle(
          color: Colors.black,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ─── Ad Ref Row ────────────────────────────────────────────────────

  Widget _buildAdRefRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          RichText(
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: Colors.black54),
              children: [
                const TextSpan(text: 'Ad Ref : '),
                TextSpan(
                  text: adRef,
                  style: const TextStyle(color: Colors.black87),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green.shade50,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.green.shade300),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: Colors.green.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Title Row ─────────────────────────────────────────────────────

  Widget _buildTitleRow() {
    final tagColors = {
      'New': Colors.green,
      'Argent': Colors.red,
      'Featured': Colors.purple,
      'Urgent': Colors.orange,
    };

    return Row(
      children: [
        Expanded(
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              ...tags.map((tag) => Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 3),
                    decoration: BoxDecoration(
                      color: tagColors[tag] ?? Colors.grey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w600),
                    ),
                  )),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Row(
          children: [
            const Icon(Icons.remove_red_eye_outlined,
                size: 16, color: Colors.grey),
            const SizedBox(width: 4),
            Text('$views',
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ],
    );
  }

  // ─── Posted Date ───────────────────────────────────────────────────

  Widget _buildPostedDate() {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: Colors.black54),
        children: [
          const TextSpan(text: 'Posted : '),
          TextSpan(
            text: postedDate,
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // ─── Description ───────────────────────────────────────────────────

  Widget _buildDescription() {
    return Text(
      description,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black87,
        height: 1.6,
      ),
    );
  }

  // ─── Image Carousel ────────────────────────────────────────────────

  Widget _buildImageCarousel() {
    final PageController controller = PageController(viewportFraction: 0.85);
    final ValueNotifier<int> currentPage = ValueNotifier(0);

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PageView.builder(
            controller: controller,
            itemCount: images.isEmpty ? 1 : images.length,
            onPageChanged: (i) => currentPage.value = i,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: images.isEmpty
                      ? Container(
                          color: Colors.grey.shade300,
                          child: const Icon(Icons.image,
                              size: 50, color: Colors.white),
                        )
                      : Image.network(
                          images[index],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: Colors.grey.shade300,
                            child: const Icon(Icons.image,
                                size: 50, color: Colors.white),
                          ),
                        ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        // Dots Indicator
        ValueListenableBuilder<int>(
          valueListenable: currentPage,
          builder: (context, page, _) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                images.isEmpty ? 1 : images.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == page ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == page ? primaryColor : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  // ─── Location Row ──────────────────────────────────────────────────

  Widget _buildLocationRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            SvgPicture.asset(AppAssets.location),
            const SizedBox(width: 6),
            Text(location,
                style:
                    const TextStyle(color: Colors.black87, fontSize: 13)),
          ],
        ),
        SvgPicture.asset(AppAssets.googlemap,),
      ],
    );
  }

  // ─── Info Row ──────────────────────────────────────────────────────

  Widget _buildInfoRow(String label, String value) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 13, color: Colors.black54),
        children: [
          TextSpan(text: label),
          TextSpan(
            text: ' $value',
            style: const TextStyle(
                color: Colors.black87, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  // ─── Expiry Row ────────────────────────────────────────────────────

  Widget _buildExpiryRow(BuildContext context ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        RichText(
          text: TextSpan(
            style: const TextStyle(fontSize: 13, color: Colors.black54),
            children: [
              const TextSpan(text: 'Expiring In : '),
              TextSpan(
                text: expiringIn,
                style: const TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: ()=>Navigator.pushNamed(context,'/report'),
          child: const Text(
            'Report Ad',
            style: TextStyle(
              color: primaryColor,
              fontSize: 13,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  // ─── Bottom Bar ────────────────────────────────────────────────────

 
}