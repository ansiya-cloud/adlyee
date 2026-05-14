part of 'favourite_bloc.dart';
// favourite_event.dart
abstract class FavouriteEvent extends Equatable {
  const FavouriteEvent();
  @override
  List<Object> get props => [];
}

class FavouriteToggled extends FavouriteEvent {
  final ListingEntity listing;
  const FavouriteToggled(this.listing);
  @override
  List<Object> get props => [listing.id];
}

class FavouriteLoaded extends FavouriteEvent {
  const FavouriteLoaded();
}