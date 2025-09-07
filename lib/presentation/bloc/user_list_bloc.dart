// lib/presentation/bloc/user_list_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_all_users_usecase.dart';

// Events
abstract class UserListEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadUsersEvent extends UserListEvent {}

class RefreshUsersEvent extends UserListEvent {}

// States
abstract class UserListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class UserListInitial extends UserListState {}

class UserListLoading extends UserListState {}

class UserListLoaded extends UserListState {
  final List<User> users;

  UserListLoaded({required this.users});

  @override
  List<Object?> get props => [users];
}

class UserListEmpty extends UserListState {}

class UserListError extends UserListState {
  final String message;

  UserListError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class UserListBloc extends Bloc<UserListEvent, UserListState> {
  final GetAllUsersUseCase getAllUsersUseCase;

  UserListBloc({required this.getAllUsersUseCase}) : super(UserListInitial()) {
    on<LoadUsersEvent>(_onLoadUsers);
    on<RefreshUsersEvent>(_onRefreshUsers);
  }

  Future<void> _onLoadUsers(
    LoadUsersEvent event,
    Emitter<UserListState> emit,
  ) async {
    print('🚀 UserListBloc: Loading all users');
    emit(UserListLoading());
    
    try {
      final users = await getAllUsersUseCase();
      
      if (users.isEmpty) {
        print('📭 UserListBloc: No users found');
        emit(UserListEmpty());
      } else {
        print('✅ UserListBloc: Loaded ${users.length} users');
        emit(UserListLoaded(users: users));
      }
    } catch (e) {
      print('❌ UserListBloc: Error loading users: $e');
      emit(UserListError(message: e.toString()));
    }
  }

  Future<void> _onRefreshUsers(
    RefreshUsersEvent event,
    Emitter<UserListState> emit,
  ) async {
    print('🔄 UserListBloc: Refreshing users');
    
    try {
      final users = await getAllUsersUseCase();
      
      if (users.isEmpty) {
        print('📭 UserListBloc: No users found after refresh');
        emit(UserListEmpty());
      } else {
        print('✅ UserListBloc: Refreshed ${users.length} users');
        emit(UserListLoaded(users: users));
      }
    } catch (e) {
      print('❌ UserListBloc: Error refreshing users: $e');
      emit(UserListError(message: e.toString()));
    }
  }
}