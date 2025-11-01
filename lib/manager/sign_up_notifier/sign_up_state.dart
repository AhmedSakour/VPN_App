import '../../models/sign_in_model.dart';

class SignUpState {
  final bool isLoading;
  final bool isSignUpSuccess;

  final SignUpModel? signModel;
  final String? errorMessage;

  const SignUpState({
    this.isLoading = false,
    this.isSignUpSuccess = false,
    this.signModel,
    this.errorMessage,
  });

  SignUpState copyWith({
    bool? isLoading,
    bool? isSignUpSuccess,
    SignUpModel? signModel,
    String? errorMessage,
  }) {
    return SignUpState(
      isLoading: isLoading ?? this.isLoading,
      isSignUpSuccess: isSignUpSuccess ?? this.isSignUpSuccess,
      signModel: signModel ?? this.signModel,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
