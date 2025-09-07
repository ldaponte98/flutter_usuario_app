// lib/presentation/bloc/address_bloc.dart - ACTUALIZADO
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
  }

  Future<void> _onAddAddress(
    AddAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    print('🚀 AddressBloc: Adding address for user ${event.userId}');
    emit(AddressLoading());
    
    try {
      final updatedUser = await addAddressUseCase(
        userId: event.userId,
        address: event.address,
      );
      
      print('✅ AddressBloc: Address added successfully. User now has ${updatedUser.addresses.length} addresses');
      
      emit(AddressSuccess(
        updatedUser: updatedUser,
        message: 'Address added successfully',
      ));
    } catch (e) {
      print('❌ AddressBloc: Error adding address: $e');
      emit(AddressError(message: e.toString()));
    }
  }

  Future<void> _onRemoveAddress(
    RemoveAddressEvent event,
    Emitter<AddressState> emit,
  ) async {
    print('🚀 AddressBloc: Removing address ${event.addressId} for user ${event.userId}');
    emit(AddressLoading());
    
    try {
      final updatedUser = await removeAddressUseCase(
        userId: event.userId,
        addressId: event.addressId,
      );
      
      print('✅ AddressBloc: Address removed successfully');
      
      emit(AddressSuccess(
        updatedUser: updatedUser,
        message: 'Address removed successfully',
      ));
    } catch (e) {
      print('❌ AddressBloc: Error removing address: $e');
      emit(AddressError(message: e.toString()));
    }
  }
}