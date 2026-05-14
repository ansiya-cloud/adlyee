//add ascreen
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/utils/app_assets.dart';
import 'package:flutter_application_1/features/home/ads/presentation/pages/ad_preview.screen.dart';

class PostAdScreen extends StatefulWidget {
  const PostAdScreen({super.key});

  @override
  State<PostAdScreen> createState() => _PostYourAdScreenState();
}

class _PostYourAdScreenState extends State<PostAdScreen> {
  String? selectedCategory;
  String? selectedSubCategory;
  String? selectedRunDays;
  String selectedAdType = 'Regular';
  bool showMobileNumber = true;
  bool connectWhatsApp = true;
  bool getContactDetails = true;
  bool agreeTerms = false;
  

  final _localityController = TextEditingController();
  final _displayDescController = TextEditingController();
  final _descController = TextEditingController();
  final _altMobileController = TextEditingController();

  final List<String> categories = ['Real Estate', 'Vehicles', 'Electronics'];
  final List<String> subCategories = ['House', 'Apartment', 'Land'];
  final List<String> adTypes = ['Regular', 'Featured', 'Urgent'];
  final List<String> runDays = ['1 Day', '3 Days', '7 Days', '15 Days', '30 Days'];
  final List<String> images = ['img1', 'img2']; // Replace with actual File list

  static const primaryColor = Color(0xFF2D6DA8);
  static const darkColor = Color(0xFF1A1A2E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      bottomNavigationBar: _buildBottomBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Post Your Ad',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildDropdown('Category*', selectedCategory, categories,
                (val) => setState(() => selectedCategory = val)),
            const SizedBox(height: 12),
            _buildDropdown('Sub Category*', selectedSubCategory, subCategories,
                (val) => setState(() => selectedSubCategory = val)),
            const SizedBox(height: 12),
            _buildLocalityField(),
            const SizedBox(height: 12),
             Image.asset(AppAssets.map),
            const SizedBox(height: 12),
            // _buildMapPlaceholder(),
            const SizedBox(height: 16),
            _buildAdTypeSelector(),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _displayDescController,
              hint: 'Enter Display Description*',

              maxLines: 2,
              maxLength: 50,

              //counterText: 'Max. 50 Characters',
            ),
            const SizedBox(height: 12),
            _buildTextField(
              controller: _descController,
              hint: 'Enter Description*',
              maxLines: 6,
              maxLength: 150,
              counterText: 'Max. 150 Characters',
            ),
            const SizedBox(height: 16),
            _buildToggleRow(),
            const SizedBox(height: 12),
            _buildAltMobileField(),
            const SizedBox(height: 16),
            _buildYesNoQuestion(
              'Do you want to connect using WhatsApp?*',
              connectWhatsApp,
              (val) => setState(() => connectWhatsApp = val),
            ),
            const SizedBox(height: 12),
            _buildYesNoQuestion(
              'I want to get contact details of interested people*',
              getContactDetails,
              (val) => setState(() => getContactDetails = val),
            ),
            const SizedBox(height: 16),
          _buildAddImageSection(),
           //Image.asset(Ap.frame1),
            const SizedBox(height: 12),
            _buildImagePreviews(),
            const SizedBox(height: 16),
            _buildDropdown('Run Ad for (Days)', selectedRunDays, runDays,
                (val) => setState(() => selectedRunDays = val)),
            const SizedBox(height: 16),
            _buildTermsRow(),
            const SizedBox(height: 8),
            _buildPayInfo(),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ─── AppBar ────────────────────────────────────────────────────────

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: const BackButton(color: Colors.black),
      actions: const [
        Padding(
          padding: EdgeInsets.only(right: 12),
          child: Row(
            children: [
              Icon(Icons.location_on_outlined, color: Colors.black, size: 16),
              SizedBox(width: 4),
              Text('Palazhi, Calicut',
                  style: TextStyle(color: Colors.black, fontSize: 13)),
              Icon(Icons.keyboard_arrow_down, color: Colors.black),
            ],
          ),
        ),
      ],
    );
  }

  // ─── Locality Field ────────────────────────────────────────────────

  Widget _buildLocalityField() {
    return TextField(
      controller: _localityController,
      decoration: InputDecoration(
        hintText: 'Type Locality or Pin Code.',
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        suffixIcon:
            const Icon(Icons.location_on_outlined, color: Colors.grey, size: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primaryColor),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }

  // ─── Use Current Location ──────────────────────────────────────────

  Widget _buildCurrentLocationButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: darkColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Use Current Location',
                style: TextStyle(color: Colors.white, fontSize: 15)),
            Icon(Icons.my_location, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }

  

  // ─── Ad Type Selector ──────────────────────────────────────────────

  Widget _buildAdTypeSelector() {
    return Row(
      children: adTypes.map((type) {
        final isSelected = selectedAdType == type;
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => selectedAdType = type),
            child: Row(
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Radio<String>(
                    value: type,
                    groupValue: selectedAdType,
                    activeColor: primaryColor,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    onChanged: (val) =>
                        setState(() => selectedAdType = val!),
                  ),
                ),
                const SizedBox(width: 4),
                Text(type,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    )),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ─── Text Field ────────────────────────────────────────────────────

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    int maxLines = 1,
    int? maxLength,
    String? counterText,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      buildCounter: counterText != null
          ? (_, {required currentLength, required isFocused, maxLength}) =>
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(counterText,
                      style: const TextStyle(
                          color: Colors.grey, fontSize: 11)),
                ),
              )
          : null,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
 // custom counter inside textfield
      suffix: Text(
        'Max. $maxLength Characters',
        style: const TextStyle(
          fontSize: 12,
          color: Colors.grey,
        ),
      ),
        // hide default counter
      counterText: '',
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primaryColor),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }

  // ─── Toggle Row ────────────────────────────────────────────────────

  Widget _buildToggleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Show Registered Mobile Number',
            style: TextStyle(fontSize: 14)),
        Switch(
          value: showMobileNumber,
          activeColor: primaryColor,
          onChanged: (val) => setState(() => showMobileNumber = val),
        ),
      ],
    );
  }

  // ─── Alternate Mobile ──────────────────────────────────────────────

  Widget _buildAltMobileField() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text('+91 |',
                style: TextStyle(fontSize: 14, color: Colors.black54)),
          ),
          Expanded(
            child: TextField(
              controller: _altMobileController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                hintText: 'Enter alternate mobile number*',
                hintStyle: TextStyle(fontSize: 13, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Yes/No Question ───────────────────────────────────────────────

  Widget _buildYesNoQuestion(
      String question, bool value, ValueChanged<bool> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question,
            style: const TextStyle(
                fontSize: 13, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: value,
              activeColor: primaryColor,
              onChanged: (_) => onChanged(true),
            ),
            const Text('Yes', style: TextStyle(fontSize: 13)),
            const SizedBox(width: 16),
            Radio<bool>(
              value: false,
              groupValue: value,
              activeColor: primaryColor,
              onChanged: (_) => onChanged(false),
            ),
            const Text('No', style: TextStyle(fontSize: 13)),
          ],
        ),
      ],
    );
  }

  // ─── Add Image ─────────────────────────────────────────────────────

  Widget _buildAddImageSection() {
    return Row(
      children: [
        ElevatedButton.icon(
          onPressed: () {
            // Integrate image_picker here
          },
          icon: const Icon(Icons.add_photo_alternate_outlined, size: 18),
          label: const Text('Add Image'),
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryColor,
            foregroundColor: Colors.white,
            padding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
          ),
        ),
        const SizedBox(width: 12),
        const Text('(Optional)',
            style: TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }

  // ─── Image Previews ────────────────────────────────────────────────

  Widget _buildImagePreviews() {
    return Wrap(
      spacing: 10,
      children: images.map((img) {
        return Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: 100,
                height: 80,
                color: Colors.grey.shade400,
                // Replace with: Image.file(file, fit: BoxFit.cover)
                child: const Icon(Icons.image,
                    size: 36, color: Colors.white),
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: GestureDetector(
                onTap: () => setState(() => images.remove(img)),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close,
                      size: 12, color: Colors.white),
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  // ─── Dropdown ──────────────────────────────────────────────────────

  Widget _buildDropdown(String hint, String? value, List<String> items,
      ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          isExpanded: true,
          value: value,
          hint: Row(
            children: [
              Text(hint,
                  style: const TextStyle(
                      color: Colors.grey, fontSize: 13)),
              if (hint.contains('*'))
                const Text('',
                    style: TextStyle(color: Colors.red)),
            ],
          ),
          icon: const Icon(Icons.keyboard_arrow_down,
              color: Colors.grey),
          items: items
              .map((e) =>
                  DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  // ─── Terms ─────────────────────────────────────────────────────────

  Widget _buildTermsRow() {
    return Row(
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: Checkbox(
            value: agreeTerms,
            activeColor: primaryColor,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4)),
            onChanged: (val) =>
                setState(() => agreeTerms = val ?? false),
          ),
        ),
        const SizedBox(width: 8),
        const Text('I agree with terms & conditions',
            style: TextStyle(fontSize: 13)),
      ],
    );
  }

  Widget _buildPayInfo() {
    return const Row(
      children: [
        Icon(Icons.info_outline, color: primaryColor, size: 16),
        SizedBox(width: 6),
        Text('Pay only ₹50 per day for your Ad',
            style: TextStyle(color: primaryColor, fontSize: 13)),
      ],
    );
  }

  // ─── Bottom Bar ────────────────────────────────────────────────────

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, -2))
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: primaryColor,
                side: const BorderSide(color: primaryColor),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: const Text('Cancel',
                  style: TextStyle(fontSize: 16)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton(
              onPressed:  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AdPreviewScreen(
          adRef: '0123456789',
          title: 'Property For Rent',
          tags: ['New', 'Argent'],
          status: 'Active',
          views: 0,
          postedDate: '22 Jul 2025 | 10:00 AM',
          description: _descController.text,
          images: [], // pass your picked image URLs/paths
          location: _localityController.text,
          alternateNumber: '+91 8606449640',
          contactNumber: '+91 8606449640',
          expiringIn: '10 Days',
          payAmount: 200,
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
              child: const Text('Preview',
                  style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Map Painter (fake map grid) ──────────────────────────────────────

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final bgPaint = Paint()..color = const Color(0xFFEEEEEE);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    // Horizontal roads
    for (double y = 20; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    // Vertical roads
    for (double x = 20; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Blocks
    final blockPaint = Paint()..color = Colors.grey.shade200;
    for (double y = 22; y < size.height - 30; y += 30) {
      for (double x = 22; x < size.width - 40; x += 40) {
        canvas.drawRect(
            Rect.fromLTWH(x, y, 36, 26), blockPaint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}