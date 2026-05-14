part of 'add_details_bloc.dart';

abstract class AddDetailsState extends Equatable {
  const AddDetailsState();

  @override
  List<Object?> get props => [];
}

class AddDetailsInitial extends AddDetailsState {
  const AddDetailsInitial();
}

class AddDetailsLoaded extends AddDetailsState {
  const AddDetailsLoaded();
}

class AddDetailsLoading extends AddDetailsState {
  const AddDetailsLoading();
}

class AddDetailsSuccess extends AddDetailsState {
  const AddDetailsSuccess();
}

class AddDetailsError extends AddDetailsState {
  final String message;

  const AddDetailsError({required this.message});

  @override
  List<Object?> get props => [message];
}
