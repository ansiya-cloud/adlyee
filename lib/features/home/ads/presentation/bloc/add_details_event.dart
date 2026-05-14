part of 'add_details_bloc.dart';

abstract class AddDetailsEvent extends Equatable {
  const AddDetailsEvent();

  @override
  List<Object?> get props => [];
}

class AddDetailsInitialized extends AddDetailsEvent {
  const AddDetailsInitialized();
}

class AddDetailsSubmitted extends AddDetailsEvent {
  const AddDetailsSubmitted();
}
