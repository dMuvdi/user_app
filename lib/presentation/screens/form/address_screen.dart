import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../bloc/form/form_bloc.dart';
import '../../bloc/form/form_event.dart';
import '../../bloc/form/form_state.dart' as bloc;
import '../../widgets/custom_text_field.dart';
import '../../widgets/searchable_dropdown.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/loading_widget.dart';
import '../../../domain/entities/country.dart';
import '../../../domain/entities/state.dart' as entity;
import '../../../domain/entities/county.dart';
import '../../../core/constants/app_constants.dart';

class AddressScreen extends StatefulWidget {
  const AddressScreen({super.key});

  @override
  State<AddressScreen> createState() => _AddressScreenState();
}

class _AddressScreenState extends State<AddressScreen> {
  final _formKey = GlobalKey<FormState>();
  final _streetAddressController = TextEditingController();
  final _postalCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Load countries when screen loads
    context.read<FormBloc>().add(const LoadCountries());

    // Initialize with existing values if any
    final formBloc = context.read<FormBloc>();
    _streetAddressController.text = formBloc.state.currentAddress.streetAddress;
    _postalCodeController.text = formBloc.state.currentAddress.postalCode;

    // Add listeners to update BLoC state in real-time
    _streetAddressController.addListener(_onStreetAddressChanged);
    _postalCodeController.addListener(_onPostalCodeChanged);
  }

  @override
  void dispose() {
    _streetAddressController.removeListener(_onStreetAddressChanged);
    _postalCodeController.removeListener(_onPostalCodeChanged);
    _streetAddressController.dispose();
    _postalCodeController.dispose();
    super.dispose();
  }

  String? _validateStreetAddress(String? value) {
    if (value == null || value.isEmpty) {
      return 'Street address is required';
    }
    if (value.length < AppConstants.minAddressLength) {
      return 'Address must be at least ${AppConstants.minAddressLength} characters';
    }
    if (value.length > AppConstants.maxAddressLength) {
      return 'Address must be less than ${AppConstants.maxAddressLength} characters';
    }
    return null;
  }

  String? _validatePostalCode(String? value) {
    if (value == null || value.isEmpty) {
      return 'Postal code is required';
    }
    if (!RegExp(r'^[0-9\w\s-]+$').hasMatch(value)) {
      return 'Please enter a valid postal code';
    }
    return null;
  }

  void _onCountryChanged(Country? country) {
    context.read<FormBloc>().add(CountryChanged(country));
    if (country != null) {
      context.read<FormBloc>().add(LoadStates(country.code));
    }
  }

  void _onStateChanged(entity.State? state) {
    context.read<FormBloc>().add(StateChanged(state));
    if (state != null && state.countryCode.isNotEmpty) {
      // Get the current form state to access country name
      final formState = context.read<FormBloc>().state;
      final countryName = formState.currentAddress.country.name;
      final stateName = state.name;
      context.read<FormBloc>().add(LoadCounties(countryName, stateName));
    }
  }

  void _onCountyChanged(County? county) {
    context.read<FormBloc>().add(CountyChanged(county));
  }

  void _onStreetAddressChanged() {
    context.read<FormBloc>().add(
      StreetAddressChanged(_streetAddressController.text.trim()),
    );
  }

  void _onPostalCodeChanged() {
    context.read<FormBloc>().add(
      PostalCodeChanged(_postalCodeController.text.trim()),
    );
  }

  void _addAddress() {
    if (_formKey.currentState!.validate()) {
      // State is already updated by listeners, just add the address
      context.read<FormBloc>().add(const AddAddress());

      // Reset form
      _streetAddressController.clear();
      _postalCodeController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Address added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _nextStep() {
    final state = context.read<FormBloc>().state;
    if (state.addresses.isNotEmpty) {
      context.read<FormBloc>().add(const NextStep());
      context.go('/review');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add at least one address'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  void _previousStep() {
    context.read<FormBloc>().add(const PreviousStep());
    context.go('/personal-info');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Address Information'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _previousStep,
        ),
      ),
      body: BlocListener<FormBloc, bloc.FormState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error!),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        },
        child: BlocBuilder<FormBloc, bloc.FormState>(
          builder: (context, state) {
            if (state.isLoading && state.countries.isEmpty) {
              return const LoadingWidget(message: 'Loading countries...');
            }

            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    Icons.location_on,
                                    color:
                                        Theme.of(context).colorScheme.secondary,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Address Information',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleLarge?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'Step 2 of 3',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.bodyMedium?.copyWith(
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Add one or more addresses. You can add multiple addresses and set one as default.',
                              style: Theme.of(
                                context,
                              ).textTheme.bodyMedium?.copyWith(
                                color:
                                    Theme.of(
                                      context,
                                    ).colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Form Fields
                    SearchableDropdown<Country>(
                      label: 'Country *',
                      items: state.countries,
                      value:
                          state.currentAddress.country.code.isNotEmpty
                              ? state.currentAddress.country
                              : null,
                      onChanged: _onCountryChanged,
                      itemBuilder: (country) => country.name,
                      hintText: 'Select a country',
                      searchHint: 'Search countries...',
                      validator:
                          (value) =>
                              value == null ? 'Please select a country' : null,
                    ),

                    const SizedBox(height: 16),

                    if (state.currentAddress.country.code.isNotEmpty) ...[
                      SearchableDropdown<entity.State>(
                        label: 'State/Province *',
                        items: state.states,
                        value:
                            state.currentAddress.state.code.isNotEmpty
                                ? state.currentAddress.state
                                : null,
                        onChanged: _onStateChanged,
                        itemBuilder: (state) => state.name,
                        hintText: 'Select a state/province',
                        searchHint: 'Search states...',
                        validator:
                            (value) =>
                                value == null
                                    ? 'Please select a state/province'
                                    : null,
                      ),

                      const SizedBox(height: 16),
                    ],

                    if (state.currentAddress.state.code.isNotEmpty) ...[
                      SearchableDropdown<County>(
                        label: 'County/City (Optional)',
                        items: state.counties,
                        value:
                            state.currentAddress.county.code.isNotEmpty
                                ? state.currentAddress.county
                                : null,
                        onChanged: _onCountyChanged,
                        itemBuilder: (county) => county.name,
                        hintText: 'Select a county/city (optional)',
                        searchHint: 'Search cities...',
                        // City field is optional - no validator needed
                      ),

                      const SizedBox(height: 16),
                    ],

                    CustomTextField(
                      label: 'Street Address *',
                      controller: _streetAddressController,
                      validator: _validateStreetAddress,
                      hintText: 'Enter your street address',
                      maxLines: 2,
                    ),

                    const SizedBox(height: 16),

                    CustomTextField(
                      label: 'Postal Code *',
                      controller: _postalCodeController,
                      validator: _validatePostalCode,
                      hintText: 'Enter your postal code',
                      keyboardType: TextInputType.text,
                    ),

                    const SizedBox(height: 24),

                    // Add Address Button
                    CustomButton(
                      text: 'Add Address',
                      onPressed: state.isAddressValid ? _addAddress : null,
                      variant: ButtonVariant.secondary,
                      icon: Icons.add,
                    ),

                    const SizedBox(height: 24),

                    // Addresses List
                    if (state.addresses.isNotEmpty) ...[
                      Text(
                        'Added Addresses',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),

                      ...state.addresses.map(
                        (address) => Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        '${address.country.name}, ${address.state.name}, ${address.county.name}',
                                        style: Theme.of(
                                          context,
                                        ).textTheme.titleSmall?.copyWith(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    if (address.isDefault)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.green,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          'Default',
                                          style: Theme.of(
                                            context,
                                          ).textTheme.labelSmall?.copyWith(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  address.streetAddress,
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  address.postalCode,
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodySmall?.copyWith(
                                    color:
                                        Theme.of(
                                          context,
                                        ).colorScheme.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    if (!address.isDefault)
                                      TextButton(
                                        onPressed: () {
                                          context.read<FormBloc>().add(
                                            SetDefaultAddress(address.id),
                                          );
                                        },
                                        child: const Text('Set as Default'),
                                      ),
                                    const Spacer(),
                                    IconButton(
                                      onPressed: () {
                                        context.read<FormBloc>().add(
                                          RemoveAddress(address.id),
                                        );
                                      },
                                      icon: const Icon(Icons.delete_outline),
                                      color:
                                          Theme.of(context).colorScheme.error,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32),
                    ],

                    // Navigation Buttons
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            text: 'Previous',
                            onPressed: _previousStep,
                            variant: ButtonVariant.outline,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: CustomButton(
                            text: 'Next: Review',
                            onPressed:
                                state.addresses.isNotEmpty ? _nextStep : null,
                            variant: ButtonVariant.primary,
                            icon: Icons.arrow_forward,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
