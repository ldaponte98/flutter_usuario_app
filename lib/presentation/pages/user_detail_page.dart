// lib/presentation/pages/user_detail_page.dart - ACTUALIZADA
import 'package:flutter/material.dart';
import '../../domain/entities/user.dart';
import '../widgets/user_info_widget.dart';
import '../widgets/address_list_widget.dart';
import 'user_form_page.dart';

class UserDetailPage extends StatelessWidget {
  final User user;

  const UserDetailPage({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Details'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            UserInfoWidget(user: user),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Addresses',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => _addAddress(context),
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AddressListWidget(
              addresses: user.addresses,
              onAddAddress: () => _addAddress(context),
            ),
          ],
        ),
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

  void _addNewUser(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const UserFormPage()),
      (route) => false,
    );
  }
}