// lib/data/models/address_model.dart
import 'package:equatable/equatable.dart';
import '../../domain/entities/address.dart';

class AddressModel extends Equatable {
  final String? id;
  final String country;
  final String state;
  final String city;
  final String physicalAddress;

  const AddressModel({
    this.id,
    required this.country,
    required this.state,
    required this.city,
    required this.physicalAddress,
  });

  // Convert from Entity to Model
  factory AddressModel.fromEntity(Address address) {
    return AddressModel(
      id: address.id,
      country: address.country,
      state: address.state,
      city: address.city,
      physicalAddress: address.physicalAddress,
    );
  }

  // Convert from Model to Entity
  Address toEntity() {
    return Address(
      id: id,
      country: country,
      state: state,
      city: city,
      physicalAddress: physicalAddress,
    );
  }

  // Convert from JSON
  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      country: json['country'],
      state: json['state'],
      city: json['city'],
      physicalAddress: json['physicalAddress'],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'country': country,
      'state': state,
      'city': city,
      'physicalAddress': physicalAddress,
    };
  }

  // Copy with method
  AddressModel copyWith({
    String? id,
    String? country,
    String? state,
    String? city,
    String? physicalAddress,
  }) {
    return AddressModel(
      id: id ?? this.id,
      country: country ?? this.country,
      state: state ?? this.state,
      city: city ?? this.city,
      physicalAddress: physicalAddress ?? this.physicalAddress,
    );
  }

  @override
  List<Object?> get props => [id, country, state, city, physicalAddress];
}