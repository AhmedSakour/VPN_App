class LoginModel {
  LoginModel({
    this.email,
    this.password,
    this.rememberMe,
  }) {
    email = email ?? '';
    password = password ?? '';
    rememberMe = rememberMe ?? false;
  }

  String? email;
  String? password;
  bool? rememberMe;

  LoginModel copyWith({
    String? email,
    String? password,
    bool? rememberMe,
  }) {
    return LoginModel(
      email: email ?? this.email,
      password: password ?? this.password,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}
