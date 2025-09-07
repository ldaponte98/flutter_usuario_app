import 'package:equatable/equatable.dart';

import 'address.dart';

class User extends Equatable {
  final String? id;
  final String firstName;
  final String lastName;
  final DateTime birthDate;
  final List<Address> addresses;

  const User({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.birthDate,
    this.addresses = const [],
  });

  @override
  List<Object?> get props => [id, firstName, lastName, birthDate, addresses];
}