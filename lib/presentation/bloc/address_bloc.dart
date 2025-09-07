// lib/presentation/bloc/address_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/address.dart';
import '../../domain/usecases/add_address_usecase.dart';
import '../../domain/usecases/remove_address_usecase.dart';

// EVENTS
abstract class AddressEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddAddressEvent extends AddressEvent {
  final String userId;
  final Address address;

  AddAddressEvent({
    required this.userId,
    required this.address,
  });

  @override
  List<Object?> get props => [userId, address];
}

class RemoveAddressEvent extends AddressEvent {
  final String userId;
  final String addressId;

  RemoveAddressEvent({
    required this.userId,
    required this.addressId,
  });

  @override
  List<Object?> get props => [userId, addressId];
}

class ResetAddressEvent extends AddressEvent {}

// STATES
abstract class AddressState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AddressInitial extends AddressState {}

class AddressLoading extends AddressState {}

class AddressSuccess extends AddressState {
  final User updatedUser;
  final String message;

  AddressSuccess({
    required this.updatedUser,
    required this.message,
  });

  @override
  List<Object?> get props => [updatedUser, message];
}

class AddressError extends AddressState {
  final String message;

  AddressError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLOC
class AddressBloc extends Bloc<AddressEvent, AddressState> {
  final AddAddressUseCase addAddressUseCase;
  final RemoveAddressUseCase removeAddressUseCase;

  AddressBloc({
    required this.addAddressUseCase,
    required this.removeAddressUseCase,
  }) : super(AddressInitial()) {
    on<AddAddressEvent>(_onAddAddress);
    on<RemoveAddressEvent>(_onRemoveAddress);
    on<ResetAddressEvent>(_onResetAddress);
  }

  Future<void> _onAddAddress(
    AddAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    emit(AddressLoading());
    try {
      final updatedUser = await addAddressUseCase(
        userId: event.userId,
        address: event.address,
      );
      emit(AddressSuccess(
        updatedUser: updatedUser,
        message: 'Address added successfully',
      ));
    } catch (e) {
      emit(AddressError(message: e.toString()));
    }
  }

  Future<void> _onRemoveAddress(
    RemoveAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    emit(AddressLoading());
    try {
      final updatedUser = await removeAddressUseCase(
        userId: event.userId,
        addressId: event.addressId,
      );
      emit(AddressSuccess(
        updatedUser: updatedUser,
        message: 'Address removed successfully',
      ));
    } catch (e) {
      emit(AddressError(message: e.toString()));
    }
  }

  void _onResetAddress(
    ResetAddressEvent event,
    Emitter<AddressState> emit,
  ) {
    emit(AddressInitial());
  }
}