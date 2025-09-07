// lib/presentation/widgets/address_form_widget.dart - ACTUALIZADO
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
            TextFormField(
              controller: _countryController,
              decoration: const InputDecoration(
                labelText: 'Country',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.public),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Country is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _stateController,
              decoration: const InputDecoration(
                labelText: 'State/Department',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_city),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'State/Department is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'City/Municipality',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.business),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'City/Municipality is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _physicalAddressController,
              decoration: const InputDecoration(
                labelText: 'Physical Address',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.home),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Physical address is required';
                }
                return null;
              },
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: widget.isLoading ? null : _saveAddress,
                child: widget.isLoading
                    ? const CircularProgressIndicator()
                    : Text(widget.existingAddress != null 
                        ? 'Update Address' 
                        : 'Add Address'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _saveAddress() {
    if (_formKey.currentState!.validate()) {
      final address = Address(
        id: widget.existingAddress?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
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