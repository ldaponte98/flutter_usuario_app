// lib/domain/entities/address.dart
import 'package:equatable/equatable.dart';

class Address extends Equatable {
  final String? id;
  final String country;
  final String state;
  final String city;
  final String physicalAddress;

  const Address({
    this.id,
    required this.country,
    required this.state,
    required this.city,
    required this.physicalAddress,
  });

  @override
  List<Object?> get props => [id, country, state, city, physicalAddress];
}