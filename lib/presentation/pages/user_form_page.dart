// lib/presentation/pages/user_form_page.dart - ACTUALIZADA
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/user_bloc.dart';
import '../widgets/user_form_widget.dart';

class UserFormPage extends StatelessWidget {
  const UserFormPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create User'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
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
            // Navegar a la página de direcciones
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