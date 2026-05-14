import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_application_1/features/home/domain/entities/listing_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'favourite_event.dart';
part 'favourite_state.dart';


// favourite_bloc.dart
class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  final List<ListingEntity> _favourites = [];

  FavouriteBloc() : super(FavouriteInitial()) {
    on<FavouriteLoaded>((event, emit) {
      emit(FavouriteUpdated(List.from(_favourites)));
    });

    on<FavouriteToggled>((event, emit) {
      final exists = _favourites.any((e) => e.id == event.listing.id);
      if (exists) {
        _favourites.removeWhere((e) => e.id == event.listing.id);
      } else {
        _favourites.add(event.listing);
      }
      emit(FavouriteUpdated(List.from(_favourites)));
    });
  }

  bool isFavourite(String id) => _favourites.any((e) => e.id == id);
}
