part of 'login_notifier.dart';

class LoginState {
  final bool isLoading;
  final bool isLoginSuccess;

  final bool isResetPasswordSuccess;
  final LoginModel? loginModel;
  final String? errorMessage;

  const LoginState({
    this.isLoading = false,
    this.isResetPasswordSuccess = false,
    this.isLoginSuccess = false,
    this.loginModel,
    this.errorMessage,
  });

  LoginState copyWith({
    bool? isLoading,
    bool? isLoginSuccess,
    bool? isResetPasswordSuccess,
    LoginModel? loginModel,
    String? errorMessage,
  }) {
    return LoginState(
      isLoading: isLoading ?? this.isLoading,
      isLoginSuccess: isLoginSuccess ?? this.isLoginSuccess,
      loginModel: loginModel ?? this.loginModel,
      errorMessage: errorMessage ?? this.errorMessage,
      isResetPasswordSuccess:
          isResetPasswordSuccess ?? this.isResetPasswordSuccess,
    );
  }
}
