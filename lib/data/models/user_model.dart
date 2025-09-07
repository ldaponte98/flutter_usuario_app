// lib/data/models/user_model.dart
import 'package:equatable/equatable.dart';
import '../../domain/entities/user.dart';
import 'address_model.dart';

class UserModel extends Equatable {
  final String? id;
  final String firstName;
  final String lastName;
  final DateTime birthDate;
  final List<AddressModel> addresses;

  const UserModel({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    this.addresses = const [],
  });

  // Convert from Entity to Model
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      firstName: user.firstName,
      lastName: user.lastName,
      birthDate: user.birthDate,
      addresses: user.addresses.map((address) => AddressModel.fromEntity(address)).toList(),
    );
  }

  // Convert from Model to Entity
  User toEntity() {
    return User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      birthDate: birthDate,
      addresses: addresses.map((addressModel) => addressModel.toEntity()).toList(),
    );
  }

  // Convert from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      birthDate: DateTime.parse(json['birthDate']),
      addresses: (json['addresses'] as List<dynamic>?)
          ?.map((addressJson) => AddressModel.fromJson(addressJson))
          .toList() ?? [],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'birthDate': birthDate.toIso8601String(),
      'addresses': addresses.map((address) => address.toJson()).toList(),
    };
  }

  // Copy with method
  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    DateTime? birthDate,
    List<AddressModel>? addresses,
  }) {
    return UserModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      birthDate: birthDate ?? this.birthDate,
      addresses: addresses ?? this.addresses,
    );
  }

  @override
  List<Object?> get props => [id, firstName, lastName, birthDate, addresses];
}