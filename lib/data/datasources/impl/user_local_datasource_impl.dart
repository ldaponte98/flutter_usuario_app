// lib/data/datasources/user_local_datasource_impl.dart - VERSIÓN MEMORIA
import '../../../domain/entities/user.dart';
import '../../models/user_model.dart';
import '../user_local_datasource.dart';

class UserLocalDataSourceImpl implements UserLocalDataSource {
  // STORAGE EN MEMORIA - SE MANTIENE MIENTRAS LA APP ESTÉ ABIERTA
  static final List<UserModel> _users = <UserModel>[];
  static int _idCounter = 1;

  @override
  Future<User> createUser(User user) async {
    try {
      // Simular delay de red
      await Future.delayed(const Duration(milliseconds: 500));
      
      // Si el usuario ya tiene ID, usarlo, sino generar uno nuevo
      final userId = user.id ?? _idCounter.toString();
      
      final userModel = UserModel.fromEntity(user).copyWith(id: userId);
      
      // Verificar si ya existe un usuario con ese ID
      final existingIndex = _users.indexWhere((u) => u.id == userId);
      if (existingIndex != -1) {
        // Actualizar usuario existente
        _users[existingIndex] = userModel;
      } else {
        // Agregar nuevo usuario
        _users.add(userModel);
        if (user.id == null) {
          _idCounter++; // Solo incrementar si generamos el ID
        }
      }
      
      print('✅ User created/updated in memory: ${userModel.firstName} ${userModel.lastName} (ID: ${userModel.id})');
      print('📊 Total users in memory: ${_users.length}');
      return userModel.toEntity();
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  @override
Future<User?> getUser(String id) async {
  try {
    print('🔍 Searching for user with ID: $id');
    print('📊 Total users in memory: ${_users.length}');
    print('📊 user in memory: ${_users}');
    await Future.delayed(const Duration(milliseconds: 200));
    
    // Buscar índice del usuario
    final index = _users.indexWhere((user) => user.id == id);
    
    if (index != -1) {
      final userModel = _users[index];
      print('✅ User found: ${userModel.firstName} ${userModel.lastName} (ID: $id)');
      return userModel.toEntity();
    } else {
      print('❌ User not found with ID: $id');
      print('📊 Available users: ${_users.map((u) => '${u.id}: ${u.firstName}').join(', ')}');
      return null;
    }
  } catch (e) {
    print('💥 Unexpected error in getUser: $e');
    return null;
  }
}

  @override
  Future<List<User>> getAllUsers() async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      print('📊 Getting all users from memory: ${_users.length} users');
      return _users.map((userModel) => userModel.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get users: $e');
    }
  }

  @override
  Future<void> updateUser(User user) async {
    try {
      await Future.delayed(const Duration(milliseconds: 400));
      
      if (user.id == null) {
        throw Exception('User ID is required for update');
      }
      
      final index = _users.indexWhere((u) => u.id == user.id);
      if (index == -1) {
        throw Exception('User with ID ${user.id} not found for update');
      }

      _users[index] = UserModel.fromEntity(user);
      print('✅ User updated: ${user.firstName} ${user.lastName} (ID: ${user.id})');
      print('📊 User now has ${user.addresses.length} addresses');
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  @override
  Future<void> deleteUser(String id) async {
    try {
      await Future.delayed(const Duration(milliseconds: 300));
      
      final initialLength = _users.length;
      _users.removeWhere((user) => user.id == id);
      
      if (_users.length == initialLength) {
        throw Exception('User with ID $id not found for deletion');
      }
      
      print('✅ User deleted: ID $id');
      print('📊 Remaining users: ${_users.length}');
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  // MÉTODOS ÚTILES PARA DEBUG
  static void clearAllUsers() {
    _users.clear();
    _idCounter = 1;
    print('🗑️ All users cleared from memory');
  }
  
  static int getUserCount() {
    return _users.length;
  }
  
  static void printAllUsers() {
    print('📊 === USERS IN MEMORY ===');
    for (final user in _users) {
      print('   ID: ${user.id} - ${user.firstName} ${user.lastName} (${user.addresses.length} addresses)');
    }
    print('📊 Total: ${_users.length} users');
  }
}