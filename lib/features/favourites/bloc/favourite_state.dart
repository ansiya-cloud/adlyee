part of 'favourite_bloc.dart';

// favourite_state.dart
abstract class FavouriteState extends Equatable {
  const FavouriteState();
  @override
  List<Object> get props => [];
}

class FavouriteInitial extends FavouriteState {}

class FavouriteUpdated extends FavouriteState {
  final List<ListingEntity> favourites;
  const FavouriteUpdated(this.favourites);
  @override
  List<Object> get props => [favourites];
}