import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/adPlay/model.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';

class AdListDetailScreen extends StatefulWidget {
  final AdDetail ad;

  const AdListDetailScreen({super.key, required this.ad});

  @override
  State<AdListDetailScreen> createState() => _AdDetailScreenState();
}

class _AdDetailScreenState extends State<AdListDetailScreen> {
  static const primaryColor = Color(0xFF2D6DA8);
  final PageController _pageController = PageController();
  int _currentImagePage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  bool get isActive => widget.ad.status == AdStatus.active;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _buildAppBar(),
      bottomNavigationBar: _buildBottomBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            _buildAdRefRow(),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleRow(),
                  const SizedBox(height: 4),
                  _buildPostedDate(),
                  const SizedBox(height: 14),
                  _buildDescription(),
                  const SizedBox(height: 14),
                  _buildImageCarousel(),
                  const SizedBox(height: 14),
                  _buildLocationRow(),
                  const Divider(height: 24, color: Color(0xFFEEEEEE)),
                  _buildPhoneRow(),
                  if (isActive) ...[
                    const Divider(height: 24, color: Color(0xFFEEEEEE)),
                    _buildInterestedSection(),
                  ],
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── AppBar ────────────────────────────────────────────────────────────

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
      leading: const BackButton(color: Colors.black),
      title: const Text(
        'View Details',
        style: TextStyle(
          color: Colors.black,
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // ─── Ad Ref Row ────────────────────────────────────────────────────────

  Widget _buildAdRefRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Ad Ref : ${widget.ad.adRef}',
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),
          _buildStatusBadge(widget.ad.status),
        ],
      ),
    );
  }

  // ─── Status Badge ──────────────────────────────────────────────────────

  Widget _buildStatusBadge(AdStatus status) {
    final config = _statusConfig(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: config['bgColor'] as Color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        config['label'] as String,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: config['textColor'] as Color,
        ),
      ),
    );
  }

  Map<String, dynamic> _statusConfig(AdStatus status) {
    switch (status) {
      case AdStatus.pendingApproval:
        return {
          'label': 'Pending Approval',
          'bgColor': const Color(0xFFE8F0FB),
          'textColor': const Color(0xFF2D6DA8),
        };
      case AdStatus.active:
        return {
          'label': 'Active',
          'bgColor': const Color(0xFFE6F7EE),
          'textColor': const Color(0xFF27AE60),
        };
      case AdStatus.expiringSoon:
        return {
          'label': 'Expiring Soon',
          'bgColor': const Color(0xFFFFF3E8),
          'textColor': const Color(0xFFF4873A),
        };
      case AdStatus.expired:
        return {
          'label': 'Expired',
          'bgColor': const Color(0xFFFFE8E8),
          'textColor': const Color(0xFFE53935),
        };
      case AdStatus.rejected:
        return {
          'label': 'Rejected',
          'bgColor': const Color(0xFFFFE8E8),
          'textColor': const Color(0xFFE53935),
        };
    }
  }

  // ─── Title Row ─────────────────────────────────────────────────────────

  Widget _buildTitleRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          widget.ad.title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Row(
          children: [
            const Icon(Icons.remove_red_eye_outlined,
                size: 16, color: Colors.black54),
            const SizedBox(width: 4),
            Text(
              '${widget.ad.views}',
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
          ],
        ),
      ],
    );
  }

  // ─── Posted Date ───────────────────────────────────────────────────────

  Widget _buildPostedDate() {
    return Text(
      'Posted : ${widget.ad.postedDate}',
      style: const TextStyle(fontSize: 13, color: Colors.black54),
    );
  }

  // ─── Description ──────────────────────────────────────────────────────

  Widget _buildDescription() {
    return Text(
      widget.ad.description,
      style: const TextStyle(
        fontSize: 14,
        color: Colors.black87,
        height: 1.5,
      ),
    );
  }

  // ─── Image Carousel ────────────────────────────────────────────────────

  Widget _buildImageCarousel() {
    if (widget.ad.imageUrls.isEmpty) return const SizedBox.shrink();

    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (i) => setState(() => _currentImagePage = i),
            itemCount: widget.ad.imageUrls.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: EdgeInsets.only(
                  right: index < widget.ad.imageUrls.length - 1 ? 8.0 : 0,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: widget.ad.imageUrls[index].startsWith('http')
                      ? Image.network(
                          widget.ad.imageUrls[index],
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _imagePlaceholder(),
                        )
                      : _imagePlaceholder(),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        _buildImageDots(),
      ],
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: Colors.grey.shade300,
      child: const Icon(Icons.image, size: 48, color: Colors.white),
    );
  }

  Widget _buildImageDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(widget.ad.imageUrls.length, (index) {
        final isActive = index == _currentImagePage;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 20 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: isActive ? primaryColor : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  // ─── Location Row ──────────────────────────────────────────────────────

  Widget _buildLocationRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            const Icon(Icons.location_on_outlined,
                size: 16, color: Colors.black54),
            const SizedBox(width: 4),
            Text(
              '${widget.ad.pincode}, ${widget.ad.location}',
              style: const TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.grey.shade200),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: const Icon(Icons.location_on, color: Colors.blue, size: 20),
        ),
      ],
    );
  }

  // ─── Phone Row ─────────────────────────────────────────────────────────

  Widget _buildPhoneRow() {
    final label = isActive ? 'Reg Phone' : 'Contact Number';
    final phone = isActive ? widget.ad.regPhone : widget.ad.contactNumber;

    return Row(
      children: [
        Text(
          '$label : ',
          style: const TextStyle(fontSize: 14, color: Colors.black54),
        ),
        Text(
          phone,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: Colors.black,
          ),
        ),
      ],
    );
  }

// ─── Interested Section ────────────────────────────────────────────────

Widget _buildInterestedSection() {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Top Row
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text(
                'Interested : ',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),

              Text(
                '${widget.ad.interestedPeople.length}',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),

          if (widget.ad.interestedPeople.length > 3)
            GestureDetector(
              onTap: () {
                // optional view all
              },
              child: const Text(
                'View All',
                style: TextStyle(
                  fontSize: 13,
                  color: primaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
        ],
      ),

      const SizedBox(height: 12),

      // Contact Cards List
      ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: widget.ad.interestedPeople.length,
        itemBuilder: (context, index) {
          final person = widget.ad.interestedPeople[index];

          return _buildContactCard(person);
        },
      ),
    ],
  );
}

  Widget _buildContactCard(InterestedPerson person) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Avatar with online indicator
          Stack(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: Colors.grey.shade300,
                backgroundImage: person.avatarUrl != null
                    ? NetworkImage(person.avatarUrl!)
                    : null,
                child: person.avatarUrl == null
                    ? const Icon(Icons.person, color: Colors.white, size: 24)
                    : null,
              ),
              if (person.isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 11,
                    height: 11,
                    decoration: BoxDecoration(
                      color: const Color(0xFF27AE60),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),

          // Name & Phone
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  person.name,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  person.phone,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          // Action buttons
          Row(
            children: [
              if (person.hasWhatsApp)
                _buildActionButton(
                  onTap: () {
                    // TODO: open WhatsApp
                  },
                  child: Image.network(
                    'https://upload.wikimedia.org/wikipedia/commons/6/6b/WhatsApp.svg',
                    width: 22,
                    height: 22,
                    errorBuilder: (_, __, ___) => const Icon(
                      Icons.chat,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                  color: const Color(0xFF25D366),
                ),
              const SizedBox(width: 8),
              _buildActionButton(
                onTap: () {
                  // TODO: make call
                },
                child: const Icon(Icons.call, color: Colors.white, size: 18),
                color: primaryColor,
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _showContactOptions(person),
                child: const Icon(Icons.more_vert,
                    size: 20, color: Colors.black45),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required VoidCallback onTap,
    required Widget child,
    required Color color,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Center(child: child),
      ),
    );
  }

  void _showContactOptions(InterestedPerson person) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.block, color: Colors.red),
              title: const Text('Block Contact'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.report_outlined, color: Colors.orange),
              title: const Text('Report'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Bottom Bar ────────────────────────────────────────────────────────

  Widget _buildBottomBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: isActive ? _buildActiveButtons() : _buildPendingButton(),
    );
  }

  Widget _buildActiveButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () {
              
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: primaryColor,
              side: const BorderSide(color: primaryColor),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Edit Or Update',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: () => _confirmStopAd(),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Stop this Ad',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPendingButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () => _confirmStopAd(),
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Stop This Ad',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  void _confirmStopAd() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Stop this Ad?'),
        content: const Text(
            'Are you sure you want to stop this ad? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: call API to stop ad
            },
            style: ElevatedButton.styleFrom(backgroundColor: primaryColor),
            child: const Text('Stop', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
