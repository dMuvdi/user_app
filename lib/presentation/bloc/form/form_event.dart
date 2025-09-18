import 'package:equatable/equatable.dart';
import '../../../domain/entities/country.dart';
import '../../../domain/entities/state.dart';
import '../../../domain/entities/county.dart';

abstract class FormEvent extends Equatable {
  const FormEvent();

  @override
  List<Object?> get props => [];
}

// Personal Information Events
class FirstNameChanged extends FormEvent {
  const FirstNameChanged(this.firstName);

  final String firstName;

  @override
  List<Object> get props => [firstName];
}

class LastNameChanged extends FormEvent {
  const LastNameChanged(this.lastName);

  final String lastName;

  @override
  List<Object> get props => [lastName];
}

class DateOfBirthChanged extends FormEvent {
  const DateOfBirthChanged(this.dateOfBirth);

  final DateTime dateOfBirth;

  @override
  List<Object> get props => [dateOfBirth];
}

// Address Events
class CountryChanged extends FormEvent {
  const CountryChanged(this.country);

  final Country? country;

  @override
  List<Object?> get props => [country];
}

class StateChanged extends FormEvent {
  const StateChanged(this.state);

  final State? state;

  @override
  List<Object?> get props => [state];
}

class CountyChanged extends FormEvent {
  const CountyChanged(this.county);

  final County? county;

  @override
  List<Object?> get props => [county];
}

class StreetAddressChanged extends FormEvent {
  const StreetAddressChanged(this.streetAddress);

  final String streetAddress;

  @override
  List<Object> get props => [streetAddress];
}

class PostalCodeChanged extends FormEvent {
  const PostalCodeChanged(this.postalCode);

  final String postalCode;

  @override
  List<Object> get props => [postalCode];
}

class AddAddress extends FormEvent {
  const AddAddress();
}

class RemoveAddress extends FormEvent {
  const RemoveAddress(this.addressId);

  final String addressId;

  @override
  List<Object> get props => [addressId];
}

class SetDefaultAddress extends FormEvent {
  const SetDefaultAddress(this.addressId);

  final String addressId;

  @override
  List<Object> get props => [addressId];
}

// Navigation Events
class NextStep extends FormEvent {
  const NextStep();
}

class PreviousStep extends FormEvent {
  const PreviousStep();
}

class SubmitForm extends FormEvent {
  const SubmitForm();
}

// Data Loading Events
class LoadCountries extends FormEvent {
  const LoadCountries();
}

class LoadStates extends FormEvent {
  const LoadStates(this.countryCode);

  final String countryCode;

  @override
  List<Object> get props => [countryCode];
}

class LoadCounties extends FormEvent {
  const LoadCounties(this.countryName, this.stateName);

  final String countryName;
  final String stateName;

  @override
  List<Object> get props => [countryName, stateName];
}

// Form Reset
class ResetForm extends FormEvent {
  const ResetForm();
}
