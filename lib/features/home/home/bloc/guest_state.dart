part of 'guest_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoaded extends HomeState {
  final bool isDarkMode;

  const HomeLoaded({
    this.isDarkMode = false,
  });

  @override
  List<Object?> get props => [isDarkMode];
}
