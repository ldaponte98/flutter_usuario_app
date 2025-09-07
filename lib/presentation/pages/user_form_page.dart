// lib/presentation/pages/user_form_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_bloc.dart';
import '../widgets/user_form_widget.dart';

class UserFormPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create User'),
        backgroundColor: Colors.blue,
      ),
      body: BlocConsumer<UserBloc, UserState>(
        listener: (context, state) {
          if (state is UserError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          } else if (state is UserSuccess) {
            Navigator.pushNamed(
              context,
              '/addresses',
              arguments: state.user,
            );
          }
        },
        builder: (context, state) {
          return UserFormWidget(
            isLoading: state is UserLoading,
          );
        },
      ),
    );
  }
}