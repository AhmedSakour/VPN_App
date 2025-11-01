class SignUpModel {
  SignUpModel({this.username, this.password, this.rememberMe, this.email}) {
    username = username ?? '';
    email = email ?? '';
    password = password ?? '';
    rememberMe = rememberMe ?? false;
  }

  String? username;
  String? password;
  String? email;
  bool? rememberMe;

  SignUpModel copyWith({
    String? username,
    String? password,
    String? email,
    bool? rememberMe,
  }) {
    return SignUpModel(
      username: username ?? this.username,
      password: password ?? this.password,
      email: email ?? this.email,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }
}
