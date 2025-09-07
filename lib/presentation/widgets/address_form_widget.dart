// lib/presentation/widgets/address_form_widget.dart - CON BLOC
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../../domain/entities/address.dart';
import '../bloc/address_bloc.dart';

class AddressFormWidget extends StatefulWidget {
  final User user;
  final bool isLoading;
  final Address? existingAddress;

  const AddressFormWidget({
    Key? key,
    required this.user,
    required this.isLoading,
    this.existingAddress,
  }) : super(key: key);

  @override
  State<AddressFormWidget> createState() => _AddressFormWidgetState();
}

class _AddressFormWidgetState extends State<AddressFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _countryController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _physicalAddressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.existingAddress != null) {
      _countryController.text = widget.existingAddress!.country;
      _stateController.text = widget.existingAddress!.state;
      _cityController.text = widget.existingAddress!.city;
      _physicalAddressController.text = widget.existingAddress!.physicalAddress;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // Info del usuario
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Adding address for:', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                    const SizedBox(height: 4),
                    Text('${widget.user.firstName} ${widget.user.lastName}', 
                         style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    Text('User ID: ${widget.user.id}', 
                         style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _countryController,
              decoration: const InputDecoration(
                labelText: 'Country',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.public),
                hintText: 'e.g., Colombia',
              ),
              validator: (value) => value?.trim().isEmpty ?? true ? 'Country is required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _stateController,
              decoration: const InputDecoration(
                labelText: 'State/Department',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
                hintText: 'e.g., Cesar',
              ),
              validator: (value) => value?.trim().isEmpty ?? true ? 'State/Department is required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'City/Municipality',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.business),
                hintText: 'e.g., Valledupar',
              ),
              validator: (value) => value?.trim().isEmpty ?? true ? 'City/Municipality is required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _physicalAddressController,
              decoration: const InputDecoration(
                labelText: 'Physical Address',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.home),
                hintText: 'e.g., Calle 15 #25-30',
              ),
              maxLines: 2,
              validator: (value) => value?.trim().isEmpty ?? true ? 'Physical address is required' : null,
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: widget.isLoading ? null : _saveAddress,
                child: widget.isLoading
                    ? const CircularProgressIndicator()
                    : Text(widget.existingAddress != null ? 'Update Address' : 'Add Address'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      // Verificar que el usuario tenga ID
      if (widget.user.id == null || widget.user.id!.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error: User ID is required'), backgroundColor: Colors.red),
        );
        return;
      }

      final address = Address(
        id: widget.existingAddress?.id,
        country: _countryController.text.trim(),
        state: _stateController.text.trim(),
        city: _cityController.text.trim(),
        physicalAddress: _physicalAddressController.text.trim(),
      );

      context.read<AddressBloc>().add(AddAddressEvent(
        userId: widget.user.id!,
        address: address,
      ));
    }
  }

  @override
  void dispose() {
    _countryController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _physicalAddressController.dispose();
    super.dispose();
  }
}