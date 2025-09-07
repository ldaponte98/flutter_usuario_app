// lib/presentation/bloc/user_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/create_user_usecase.dart';

// Events
abstract class UserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateUserEvent extends UserEvent {
  final User user;
  CreateUserEvent({required this.user});
  
  @override
  List<Object?> get props => [user];
}

// States
abstract class UserState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserInitial extends UserState {}
class UserLoading extends UserState {}
class UserSuccess extends UserState {
  final User user;
  UserSuccess({required this.user});
  
  @override
  List<Object?> get props => [user];
}
class UserError extends UserState {
  final String message;
  UserError({required this.message});
  
  @override
  List<Object?> get props => [message];
}

// BLoC
class UserBloc extends Bloc<UserEvent, UserState> {
  final CreateUserUseCase createUserUseCase;

  UserBloc({required this.createUserUseCase}) : super(UserInitial()) {
    on<CreateUserEvent>(_onCreateUser);
  }

  Future<void> _onCreateUser(
    CreateUserEvent event,
    Emitter<UserState> emit,
  ) async {
    emit(UserLoading());
    try {
      await createUserUseCase(event.user);
      emit(UserSuccess(user: event.user));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }
}