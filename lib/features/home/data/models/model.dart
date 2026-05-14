import '../../domain/entities/listing_entity.dart';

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

  // Mock data factory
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
      ),
    ];
  }
}