import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'add_details_event.dart';
part 'add_details_state.dart';

class AddDetailsBloc extends Bloc<AddDetailsEvent, AddDetailsState> {
  AddDetailsBloc() : super(const AddDetailsInitial()) {
    on<AddDetailsInitialized>(_onAddDetailsInitialized);
    on<AddDetailsSubmitted>(_onAddDetailsSubmitted);
  }

  Future<void> _onAddDetailsInitialized(
    AddDetailsInitialized event,
    Emitter<AddDetailsState> emit,
  ) async {
    emit(const AddDetailsLoaded());
  }

  Future<void> _onAddDetailsSubmitted(
    AddDetailsSubmitted event,
    Emitter<AddDetailsState> emit,
  ) async {
    emit(const AddDetailsLoading());
    try {
      // TODO: Implement submission logic
      await Future.delayed(const Duration(seconds: 1));
      emit(const AddDetailsSuccess());
    } catch (e) {
      emit(AddDetailsError(message: e.toString()));
    }
  }
}
