import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'guest_event.dart';
part 'guest_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<HomeInitialized>(_onHomeInitialized);
    on<HomeToggleTheme>(_onHomeToggleTheme);
  }

  Future<void> _onHomeInitialized(
    HomeInitialized event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoaded());
  }

  Future<void> _onHomeToggleTheme(
    HomeToggleTheme event,
    Emitter<HomeState> emit,
  ) async {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(HomeLoaded(isDarkMode: !currentState.isDarkMode));
    }
  }
}
