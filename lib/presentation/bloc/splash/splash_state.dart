import 'package:equatable/equatable.dart';

class SplashState extends Equatable {
  const SplashState({
    this.isLoading = false,
    this.loadingMessage,
    this.error,
    this.isDataLoaded = false,
  });

  final bool isLoading;
  final String? loadingMessage;
  final String? error;
  final bool isDataLoaded;

  SplashState copyWith({
    bool? isLoading,
    String? loadingMessage,
    String? error,
    bool? isDataLoaded,
  }) {
    return SplashState(
      isLoading: isLoading ?? this.isLoading,
      loadingMessage: loadingMessage ?? this.loadingMessage,
      error: error,
      isDataLoaded: isDataLoaded ?? this.isDataLoaded,
    );
  }

  @override
  List<Object?> get props => [isLoading, loadingMessage, error, isDataLoaded];
}
