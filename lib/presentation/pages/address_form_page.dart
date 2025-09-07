// lib/presentation/pages/address_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/address.dart';
import '../bloc/address_bloc.dart';
import '../widgets/address_form_widget.dart';

class AddressFormPage extends StatelessWidget {
  final User user;

  const AddressFormPage({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Address'),
        backgroundColor: Colors.green,
      ),
      body: BlocConsumer<AddressBloc, AddressState>(
        listener: (context, state) {
          if (state is AddressError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is AddressSuccess) {
            Navigator.pushNamed(
              context,
              '/user-detail',
              arguments: state.updatedUser,
            );
          }
        },
        builder: (context, state) {
          return AddressFormWidget(
            user: user,
            isLoading: state is AddressLoading,
          );
        },
      ),
    );
  }
}