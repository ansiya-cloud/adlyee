// lib/models/ad_models.dart

enum AdStatus { pendingApproval, active, expiringSoon, expired, rejected }

// ─── Submission History Model ─────────────────────────────────────────────────

class AdSubmission {
  final String adRef;
  final String title;
  final String date;
  final int views;
  final String description;
  final String location;
  final int interested;
  final AdStatus status;

  const AdSubmission({
    required this.adRef,
    required this.title,
    required this.date,
    required this.views,
    required this.description,
    required this.location,
    required this.interested,
    required this.status,
  });
}

// ─── Detail Screen Models ─────────────────────────────────────────────────────

class InterestedPerson {
  final String name;
  final String phone;
  final String? avatarUrl;
  final bool isOnline;
  final bool hasWhatsApp;

  const InterestedPerson({
    required this.name,
    required this.phone,
    this.avatarUrl,
    this.isOnline = false,
    this.hasWhatsApp = true,
  });
}

class AdDetail {
  final String adRef;
  final String title;
  final String postedDate;
  final int views;
  final String description;
  final List<String> imageUrls;
  final String location;
  final String pincode;
  final String regPhone;
  final String contactNumber;
  final AdStatus status;
  final List<InterestedPerson> interestedPeople;

  const AdDetail({
    required this.adRef,
    required this.title,
    required this.postedDate,
    required this.views,
    required this.description,
    required this.imageUrls,
    required this.location,
    required this.pincode,
    required this.regPhone,
    required this.contactNumber,
    required this.status,
    this.interestedPeople = const [],
  });
}