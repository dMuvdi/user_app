import 'package:equatable/equatable.dart';
import '../../../domain/entities/address.dart';
import '../../../domain/entities/country.dart';
import '../../../domain/entities/state.dart';
import '../../../domain/entities/county.dart';

enum FormStep { personalInfo, address, review }

class FormState extends Equatable {
  const FormState({
    this.currentStep = FormStep.personalInfo,
    this.firstName = '',
    this.lastName = '',
    this.dateOfBirth,
    this.currentAddress = const Address(
      id: '',
      country: Country(code: '', name: ''),
      state: State(code: '', name: '', countryCode: ''),
      county: County(code: '', name: '', stateCode: '', countryCode: ''),
      streetAddress: '',
      postalCode: '',
    ),
    this.addresses = const [],
    this.countries = const [],
    this.states = const [],
    this.counties = const [],
    this.isLoading = false,
    this.error,
    this.isFormValid = false,
    this.isSubmitting = false,
    this.isSubmitted = false,
  });

  final FormStep currentStep;
  final String firstName;
  final String lastName;
  final DateTime? dateOfBirth;
  final Address currentAddress;
  final List<Address> addresses;
  final List<Country> countries;
  final List<State> states;
  final List<County> counties;
  final bool isLoading;
  final String? error;
  final bool isFormValid;
  final bool isSubmitting;
  final bool isSubmitted;

  FormState copyWith({
    FormStep? currentStep,
    String? firstName,
    String? lastName,
    DateTime? dateOfBirth,
    Address? currentAddress,
    List<Address>? addresses,
    List<Country>? countries,
    List<State>? states,
    List<County>? counties,
    bool? isLoading,
    String? error,
    bool? isFormValid,
    bool? isSubmitting,
    bool? isSubmitted,
  }) {
    return FormState(
      currentStep: currentStep ?? this.currentStep,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      currentAddress: currentAddress ?? this.currentAddress,
      addresses: addresses ?? this.addresses,
      countries: countries ?? this.countries,
      states: states ?? this.states,
      counties: counties ?? this.counties,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      isFormValid: isFormValid ?? this.isFormValid,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSubmitted: isSubmitted ?? this.isSubmitted,
    );
  }

  bool get isPersonalInfoValid {
    return firstName.isNotEmpty && lastName.isNotEmpty && dateOfBirth != null;
  }

  bool get isAddressValid {
    return currentAddress.country.code.isNotEmpty &&
        currentAddress.state.code.isNotEmpty &&
        // County is optional, so we don't check if it's empty
        currentAddress.streetAddress.isNotEmpty &&
        currentAddress.postalCode.isNotEmpty;
  }

  bool get canProceedToNextStep {
    switch (currentStep) {
      case FormStep.personalInfo:
        return isPersonalInfoValid;
      case FormStep.address:
        return isAddressValid;
      case FormStep.review:
        return true;
    }
  }

  @override
  List<Object?> get props => [
    currentStep,
    firstName,
    lastName,
    dateOfBirth,
    currentAddress,
    addresses,
    countries,
    states,
    counties,
    isLoading,
    error,
    isFormValid,
    isSubmitting,
    isSubmitted,
  ];
}
