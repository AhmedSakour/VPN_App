import 'dart:developer';

import '../../core/app_export.dart';

final signNotifierProvider =
    StateNotifierProvider.autoDispose<SignUpNotifier, SignUpState>(
  (ref) => SignUpNotifier(
    SignUpState(
      signModel: SignUpModel(),
    ),
  ),
);

class SignUpNotifier extends StateNotifier<SignUpState> {
  SignUpNotifier(super.state) {
    initialize();
  }

  void initialize() {
    state = state.copyWith(isLoading: false);
  }

  void updateUsername(String value) {
    SignUpModel updatedModel = state.signModel?.copyWith(username: value) ??
        SignUpModel(username: value);
    state = state.copyWith(signModel: updatedModel);
  }

  void updatePassword(String value) {
    SignUpModel updatedModel = state.signModel?.copyWith(password: value) ??
        SignUpModel(password: value);
    state = state.copyWith(signModel: updatedModel);
  }

  void updateEmail(String value) {
    SignUpModel updatedModel = state.signModel?.copyWith(email: value) ??
        SignUpModel(email: value.trim());
    state = state.copyWith(signModel: updatedModel);
  }

  final supabase = Supabase.instance.client;

  Future<void> signUp() async {
    state = state.copyWith(isLoading: true, errorMessage: null);
    try {
      final AuthResponse res = await supabase.auth.signUp(
        email: state.signModel!.email,
        password: state.signModel!.password!,
      );

      final User? user = res.user;

      if (user != null) {
        log(" User signed up and logged in: ${user.id}");
        state = state.copyWith(
          isLoading: false,
          isSignUpSuccess: true,
        );
      } else {
        log(" Sign-up complete, but user is not immediately logged in. Check email for verification.");
        state = state.copyWith(
          isLoading: false,
          isSignUpSuccess: true,
        );
      }
    } catch (e) {
      final failure = Failure.fromException(e);
      state = state.copyWith(
        isLoading: false,
        isSignUpSuccess: false,
        errorMessage: failure.message,
      );
      log('Sign Up Error: ${failure.toString()}');
    }
  }
}
