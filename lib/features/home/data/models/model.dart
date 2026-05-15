import '../../domain/entities/listing_entity.dart';

// Today grid
class ListingModel extends ListingEntity {
  const ListingModel({
    required super.id,
    required super.title,
    required super.description,
    required super.date,
    required super.views,
    required super.location,
    super.price,
    required super.tag,
    required super.status,
    super.isAd,
    super.showActivityStatus,  // ✅ NEW
    super.activityStatus,      // ✅ NEW
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) {
    return ListingModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: json['date'],
      views: json['views'],
      location: json['location'],
      price: json['price']?.toDouble(),
      tag: ListingTag.values.firstWhere(
        (e) => e.name == json['tag'],
        orElse: () => ListingTag.none,
      ),
      status: ListingStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ListingStatus.unread,
      ),
      isAd: json['isAd'] ?? false,
    );
  }

  // ✅ Override copyWith to return ListingModel not ListingEntity
  @override
  ListingModel copyWith({
    bool? showActivityStatus,
    ListingActivityStatus? activityStatus,
  }) {
    return ListingModel(
      id: id,
      title: title,
      description: description,
      date: date,
      views: views,
      location: location,
      price: price,
      tag: tag,
      status: status,
      isAd: isAd,
      showActivityStatus: showActivityStatus ?? this.showActivityStatus,
      activityStatus: activityStatus ?? this.activityStatus,
    );
  }

  static List<ListingModel> getMockListings() {
    return [
      // Today's listings
      const ListingModel(
        id: '1',
        title: 'Rent House',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 200,
        location: 'Palazhi, Calicut',
        tag: ListingTag.newTag,
        status: ListingStatus.viewed,
        showActivityStatus: false,          // ✅
        activityStatus: ListingActivityStatus.active, // ✅
      ),
      const ListingModel(
        id: '2',
        title: 'Car For Sale',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 100,
        location: 'Pantheramkavu, Calicut',
        tag: ListingTag.featured,
        status: ListingStatus.unread,
        showActivityStatus: false,          // ✅
        activityStatus: ListingActivityStatus.active, // ✅
      ),
      const ListingModel(
        id: '3',
        title: 'Property For Rent',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 200,
        location: 'Palazhi, Calicut',
        tag: ListingTag.urgent,
        status: ListingStatus.unread,
        showActivityStatus: false,          // ✅
        activityStatus: ListingActivityStatus.active, // ✅
      ),
      // Ad card placeholder
      const ListingModel(
        id: 'ad1',
        title: 'ADS',
        description: 'Admin Can Post Banners In This Space.',
        date: '',
        views: 0,
        location: '',
        tag: ListingTag.none,
        status: ListingStatus.unread,
        isAd: true,
      ),
      // Yesterday's listings
      const ListingModel(
        id: '4',
        title: 'Car For Sale',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 100,
        location: 'Pantheramkavu, Calicut',
        tag: ListingTag.none,
        status: ListingStatus.unread,
        showActivityStatus: true,                      // ✅
        activityStatus: ListingActivityStatus.active,  // ✅ green dot
      ),
      const ListingModel(
        id: '5',
        title: 'Rent House',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '22 Jul 2025',
        views: 200,
        location: 'Palazhi, Calicut',
        tag: ListingTag.newTag,
        status: ListingStatus.unread,
        showActivityStatus: true,                          // ✅
        activityStatus: ListingActivityStatus.expiringSoon, // ✅ orange dot
      ),
      const ListingModel(
        id: '6',
        title: 'Job Opening',
        description: 'Lorem Ipsum Dolor Sit Amet, Consectetur Elit Sed.',
        date: '10 Jul 2025',
        views: 200,
        location: 'Govt. Cyberpark, Calicut',
        tag: ListingTag.none,
        status: ListingStatus.unread,
        showActivityStatus: true,                      // ✅
        activityStatus: ListingActivityStatus.expired, // ✅ red dot
      ),
    ];
  }
}