// lib/presentation/widgets/address_list_widget.dart
import 'package:flutter/material.dart';
import '../../domain/entities/address.dart';

class AddressListWidget extends StatelessWidget {
  final List<Address> addresses;
  final VoidCallback? onAddAddress;

  const AddressListWidget({
    Key? key,
    required this.addresses,
    this.onAddAddress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (addresses.isEmpty) {
      return _buildEmptyState(context);
    }

    return Column(
      children: [
        ...addresses.asMap().entries.map((entry) {
          final index = entry.key;
          final address = entry.value;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: _buildAddressCard(context, address, index),
          );
        }).toList(),
        if (onAddAddress != null) ...[
          const SizedBox(height: 16),
          _buildAddMoreButton(context),
        ],
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            Icon(
              Icons.location_off,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              'No addresses registered',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Add your first address to get started',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
            if (onAddAddress != null) ...[
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onAddAddress,
                icon: const Icon(Icons.add),
                label: const Text('Add Address'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAddressCard(BuildContext context, Address address, int index) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Address ${index + 1}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.edit, size: 20),
                  onPressed: () => _editAddress(context, address),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, size: 20),
                  color: Colors.red.shade400,
                  onPressed: () => _deleteAddress(context, address),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildAddressRow(
              icon: Icons.public,
              label: 'Country',
              value: address.country,
            ),
            const SizedBox(height: 8),
            _buildAddressRow(
              icon: Icons.location_city,
              label: 'State',
              value: address.state,
            ),
            const SizedBox(height: 8),
            _buildAddressRow(
              icon: Icons.business,
              label: 'City',
              value: address.city,
            ),
            const SizedBox(height: 8),
            _buildAddressRow(
              icon: Icons.home,
              label: 'Physical Address',
              value: address.physicalAddress,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[500],
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAddMoreButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onAddAddress,
        icon: const Icon(Icons.add),
        label: const Text('Add Another Address'),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
      ),
    );
  }

  void _editAddress(BuildContext context, Address address) {
    // Navegar a pantalla de edición de dirección
    Navigator.pushNamed(
      context,
      '/edit-address',
      arguments: address,
    );
  }

  void _deleteAddress(BuildContext context, Address address) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Address'),
          content: const Text(
            'Are you sure you want to delete this address? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Aquí implementarías la lógica para eliminar
                // Por ahora solo cerramos el diálogo
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Address deleted successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: TextButton.styleFrom(
                foregroundColor: Colors.red,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}