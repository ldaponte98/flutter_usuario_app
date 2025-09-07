// lib/main.dart - AGREGAR UserListBloc y ruta
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'injection_container.dart' as di;
import 'presentation/bloc/user_bloc.dart';
import 'presentation/bloc/user_list_bloc.dart'; // ← NUEVO
import 'presentation/bloc/address_bloc.dart';
import 'presentation/pages/user_form_page.dart';
import 'presentation/pages/user_list_page.dart'; // ← NUEVO
import 'presentation/pages/address_form_page.dart';
import 'presentation/pages/user_detail_page.dart';
import 'domain/entities/user.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserBloc>(create: (context) => di.sl<UserBloc>()),
        BlocProvider<UserListBloc>(create: (context) => di.sl<UserListBloc>()), // ← NUEVO
        BlocProvider<AddressBloc>(create: (context) => di.sl<AddressBloc>()),
      ],
      child: MaterialApp(
        title: 'User Management App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true),
        home: const UserListPage(), // ← CAMBIAR A UserListPage como inicio
        routes: {
          '/user-form': (context) => const UserFormPage(),
          '/user-list': (context) => const UserListPage(), // ← NUEVA RUTA
          '/addresses': (context) {
            final user = ModalRoute.of(context)!.settings.arguments as User;
            return AddressFormPage(user: user);
          },
          '/user-detail': (context) {
            final user = ModalRoute.of(context)!.settings.arguments as User;
            return UserDetailPage(user: user);
          },
        },
      ),
    );
  }
}