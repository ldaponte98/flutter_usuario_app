// lib/presentation/bloc/user_bloc.dart - ACTUALIZADO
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
    print('🚀 UserBloc: Creating user ${event.user.firstName} ${event.user.lastName}');
    emit(UserLoading());
    
    try {
      final createdUser = await createUserUseCase(event.user);
      print('✅ UserBloc: User created successfully with ID: ${createdUser.id}');
      emit(UserSuccess(user: createdUser));
    } catch (e) {
      print('❌ UserBloc: Error creating user: $e');
      emit(UserError(message: e.toString()));
    }
  }
}