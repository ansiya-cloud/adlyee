import 'package:equatable/equatable.dart';

enum ListingTag { newTag, featured, urgent, suitable, none }

enum ListingStatus { unread, viewed }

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
  });

  @override
  List<Object?> get props =>
      [id, title, description, date, views, location, price, tag, status, isAd];
}