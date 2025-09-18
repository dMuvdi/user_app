import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/usecases/get_counties.dart';
import '../../../domain/usecases/get_countries.dart';
import '../../../domain/usecases/get_states.dart';
import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc({
    required GetCountries getCountries,
    required GetStates getStates,
    required GetCounties getCounties,
  }) : _getCountries = getCountries,
       _getStates = getStates,
       _getCounties = getCounties,
       super(const SplashState()) {
    on<LoadInitialData>(_onLoadInitialData);
  }

  final GetCountries _getCountries;
  final GetStates _getStates;
  final GetCounties _getCounties;

  Future<void> _onLoadInitialData(
    LoadInitialData event,
    Emitter<SplashState> emit,
  ) async {
    emit(
      state.copyWith(isLoading: true, loadingMessage: 'Loading countries...'),
    );

    try {
      // Load countries first
      await _getCountries();
      emit(state.copyWith(loadingMessage: 'Loading location data...'));

      // Simulate loading other initial data
      await Future.delayed(const Duration(seconds: 1));

      emit(state.copyWith(isLoading: false, isDataLoaded: true));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
