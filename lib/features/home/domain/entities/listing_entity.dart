import 'package:equatable/equatable.dart';

enum ListingTag { newTag, featured, urgent, none}

enum ListingStatus { unread, viewed }

enum ListingActivityStatus {
  active,
  expiringSoon,
  expired,
}

class ListingEntity extends Equatable {
  final String id;
  final String title;
  final String description;
  final String date;
  final int views;
  final String location;
  final double? price;
  final ListingTag tag;
  final ListingStatus status;
  final bool isAd;

    // NEW
  final bool showActivityStatus;
  final ListingActivityStatus? activityStatus;


  const ListingEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.views,
    required this.location,
    this.price,
    
    required this.tag,
    required this.status,
    this.isAd = false,

       // NEW
    this.showActivityStatus = false,
    this.activityStatus,
  });

  ListingEntity copyWith({
  bool? showActivityStatus,
  ListingActivityStatus? activityStatus,
}) {
  return ListingEntity(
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
    showActivityStatus:
        showActivityStatus ?? this.showActivityStatus,
    activityStatus:
        activityStatus ?? this.activityStatus,
  );
}

  @override
  List<Object?> get props =>
      [
        id, title, description, date, views, location, price, tag, status, isAd,
         // NEW
        showActivityStatus,
        activityStatus,]
        ;
}