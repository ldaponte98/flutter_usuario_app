// lib/presentation/pages/user_detail_page.dart - ACTUALIZADA
import 'package:flutter/material.dart';
import '../../domain/entities/user.dart';
import '../widgets/user_info_widget.dart';
import '../widgets/address_list_widget.dart';

class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_location),
            onPressed: () => _addAddress(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserInfoWidget(user: user),
            const SizedBox(height: 24),
            const Text(
              'Addresses',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            AddressListWidget(
              addresses: user.addresses,
              onAddAddress: () => _addAddress(context),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _addAddress(context),
        child: const Icon(Icons.add),
        tooltip: 'Add Address',
      ),
    );
  }

  void _addAddress(BuildContext context) {
    Navigator.pushNamed(
      context,
      '/addresses',
      arguments: user,
    );
  }
}