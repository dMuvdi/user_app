import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import '../../../domain/entities/address.dart';
import '../../../domain/entities/country.dart';
import '../../../domain/entities/county.dart';
import '../../../domain/entities/state.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/get_counties.dart';
import '../../../domain/usecases/get_countries.dart';
import '../../../domain/usecases/get_states.dart';
import '../../../domain/usecases/save_user.dart';
import 'form_event.dart';
import 'form_state.dart';

class FormBloc extends Bloc<FormEvent, FormState> {
  FormBloc({
    required GetCountries getCountries,
    required GetStates getStates,
    required GetCounties getCounties,
    required SaveUser saveUser,
  }) : _getCountries = getCountries,
       _getStates = getStates,
       _getCounties = getCounties,
       _saveUser = saveUser,
       super(const FormState()) {
    on<FirstNameChanged>(_onFirstNameChanged);
    on<LastNameChanged>(_onLastNameChanged);
    on<DateOfBirthChanged>(_onDateOfBirthChanged);
    on<CountryChanged>(_onCountryChanged);
    on<StateChanged>(_onStateChanged);
    on<CountyChanged>(_onCountyChanged);
    on<StreetAddressChanged>(_onStreetAddressChanged);
    on<PostalCodeChanged>(_onPostalCodeChanged);
    on<AddAddress>(_onAddAddress);
    on<RemoveAddress>(_onRemoveAddress);
    on<SetDefaultAddress>(_onSetDefaultAddress);
    on<NextStep>(_onNextStep);
    on<PreviousStep>(_onPreviousStep);
    on<SubmitForm>(_onSubmitForm);
    on<LoadCountries>(_onLoadCountries);
    on<LoadStates>(_onLoadStates);
    on<LoadCounties>(_onLoadCounties);
    on<ResetForm>(_onResetForm);
  }

  final GetCountries _getCountries;
  final GetStates _getStates;
  final GetCounties _getCounties;
  final SaveUser _saveUser;
  final Uuid _uuid = const Uuid();

  void _onFirstNameChanged(FirstNameChanged event, Emitter<FormState> emit) {
    emit(state.copyWith(firstName: event.firstName));
  }

  void _onLastNameChanged(LastNameChanged event, Emitter<FormState> emit) {
    emit(state.copyWith(lastName: event.lastName));
  }

  void _onDateOfBirthChanged(
    DateOfBirthChanged event,
    Emitter<FormState> emit,
  ) {
    emit(state.copyWith(dateOfBirth: event.dateOfBirth));
  }

  void _onCountryChanged(CountryChanged event, Emitter<FormState> emit) {
    final newAddress = state.currentAddress.copyWith(country: event.country);
    emit(
      state.copyWith(
        currentAddress: newAddress,
        states: const [], // Reset states when country changes
        counties: const [], // Reset counties when country changes
      ),
    );
  }

  void _onStateChanged(StateChanged event, Emitter<FormState> emit) {
    final newAddress = state.currentAddress.copyWith(state: event.state);
    emit(
      state.copyWith(
        currentAddress: newAddress,
        counties: const [], // Reset counties when state changes
      ),
    );
  }

  void _onCountyChanged(CountyChanged event, Emitter<FormState> emit) {
    final newAddress = state.currentAddress.copyWith(county: event.county);
    emit(state.copyWith(currentAddress: newAddress));
  }

  void _onStreetAddressChanged(
    StreetAddressChanged event,
    Emitter<FormState> emit,
  ) {
    final newAddress = state.currentAddress.copyWith(
      streetAddress: event.streetAddress,
    );
    emit(state.copyWith(currentAddress: newAddress));
  }

  void _onPostalCodeChanged(PostalCodeChanged event, Emitter<FormState> emit) {
    final newAddress = state.currentAddress.copyWith(
      postalCode: event.postalCode,
    );
    emit(state.copyWith(currentAddress: newAddress));
  }

  void _onAddAddress(AddAddress event, Emitter<FormState> emit) {
    if (state.isAddressValid) {
      final newAddress = state.currentAddress.copyWith(id: _uuid.v4());
      final updatedAddresses = List<Address>.from(state.addresses)
        ..add(newAddress);

      // Reset current address
      final resetAddress = const Address(
        id: '',
        country: Country(code: '', name: ''),
        state: State(code: '', name: '', countryCode: ''),
        county: County(code: '', name: '', stateCode: '', countryCode: ''),
        streetAddress: '',
        postalCode: '',
      );

      emit(
        state.copyWith(
          addresses: updatedAddresses,
          currentAddress: resetAddress,
          states: const [],
          counties: const [],
        ),
      );
    }
  }

  void _onRemoveAddress(RemoveAddress event, Emitter<FormState> emit) {
    final updatedAddresses =
        state.addresses
            .where((address) => address.id != event.addressId)
            .toList();
    emit(state.copyWith(addresses: updatedAddresses));
  }

  void _onSetDefaultAddress(SetDefaultAddress event, Emitter<FormState> emit) {
    final updatedAddresses =
        state.addresses.map((address) {
          return address.copyWith(isDefault: address.id == event.addressId);
        }).toList();
    emit(state.copyWith(addresses: updatedAddresses));
  }

  void _onNextStep(NextStep event, Emitter<FormState> emit) {
    if (state.canProceedToNextStep) {
      switch (state.currentStep) {
        case FormStep.personalInfo:
          emit(state.copyWith(currentStep: FormStep.address));
          break;
        case FormStep.address:
          emit(state.copyWith(currentStep: FormStep.review));
          break;
        case FormStep.review:
          // This should trigger form submission
          break;
      }
    }
  }

  void _onPreviousStep(PreviousStep event, Emitter<FormState> emit) {
    switch (state.currentStep) {
      case FormStep.personalInfo:
        // Already at first step
        break;
      case FormStep.address:
        emit(state.copyWith(currentStep: FormStep.personalInfo));
        break;
      case FormStep.review:
        emit(state.copyWith(currentStep: FormStep.address));
        break;
    }
  }

  Future<void> _onSubmitForm(SubmitForm event, Emitter<FormState> emit) async {
    emit(state.copyWith(isSubmitting: true, error: null));

    try {
      final user = User(
        id: _uuid.v4(),
        firstName: state.firstName,
        lastName: state.lastName,
        dateOfBirth: state.dateOfBirth!,
        addresses: state.addresses,
      );

      await _saveUser(user);
      emit(state.copyWith(isSubmitting: false, isSubmitted: true));
    } catch (e) {
      emit(state.copyWith(isSubmitting: false, error: e.toString()));
    }
  }

  Future<void> _onLoadCountries(
    LoadCountries event,
    Emitter<FormState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final countries = await _getCountries();
      emit(state.copyWith(countries: countries, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onLoadStates(LoadStates event, Emitter<FormState> emit) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final states = await _getStates(event.countryCode);
      emit(state.copyWith(states: states, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  Future<void> _onLoadCounties(
    LoadCounties event,
    Emitter<FormState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final counties = await _getCounties(event.countryName, event.stateName);
      emit(state.copyWith(counties: counties, isLoading: false));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }

  void _onResetForm(ResetForm event, Emitter<FormState> emit) {
    emit(const FormState());
  }
}
