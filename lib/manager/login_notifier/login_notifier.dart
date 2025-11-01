import 'dart:async';
import 'dart:developer';

import '../../core/app_export.dart';

part 'login_state.dart';

final loginNotifierProvider =
    StateNotifierProvider.autoDispose<LoginNotifier, LoginState>(
  (ref) => LoginNotifier(
    LoginState(
      loginModel: LoginModel(),
    ),
  ),
);

class LoginNotifier extends StateNotifier<LoginState> {
  LoginNotifier(super.state) {
    initialize();
  }

  void initialize() {
    state = state.copyWith(isLoading: false);
  }

  void updateEmail(String value) {
    LoginModel updatedModel =
        state.loginModel?.copyWith(email: value) ?? LoginModel(email: value);
    state = state.copyWith(loginModel: updatedModel);
  }

  void updatePassword(String value) {
    LoginModel updatedModel = state.loginModel?.copyWith(password: value) ??
        LoginModel(password: value);
    state = state.copyWith(loginModel: updatedModel);
  }

  final supabase = Supabase.instance.client;

  Future<void> signIn() async {
    state = state.copyWith(isLoading: true);
    try {
      final AuthResponse res = await supabase.auth.signInWithPassword(
        email: state.loginModel!.email,
        password: state.loginModel!.password!,
      );

      final User? user = res.user;
      log("Signed in as: ${user?.email}");

      state = state.copyWith(
        isLoading: false,
        isLoginSuccess: true,
      );
    } catch (e) {
      final failure = Failure.fromException(e);
      state = state.copyWith(
        isLoading: false,
        isLoginSuccess: false,
        errorMessage: failure.message,
      );
      log(failure.toString());
    }
  }

  Future<void> signInWithGoogle() async {
    state = state.copyWith(isLoading: true);
    const webClientId =
        '857424599594-vq6kuteo5hsdqqnvbmh23fi7rrs138e9.apps.googleusercontent.com';

    try {
      final GoogleSignIn googleSignIn =
          GoogleSignIn(serverClientId: webClientId);
      await googleSignIn.signOut();

      final googleUser = await googleSignIn.signIn();
      final googleAuth = await googleUser!.authentication;

      final AuthResponse res = await supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: googleAuth.accessToken,
      );

      log('User signed in with Google: ${res.session?.user.email}');
      state = state.copyWith(
        isLoading: false,
        isLoginSuccess: true,
      );
    } catch (e) {
      final failure = Failure.fromException(e);
      state = state.copyWith(
        isLoading: false,
        isLoginSuccess: false,
        errorMessage: failure.message,
      );
    }
  }

  Future<void> requestResetPassword(String email) async {
    state = state.copyWith(isLoading: true);
    try {
      await supabase.auth.resetPasswordForEmail(
        email,
        redirectTo: 'devcode://password-reset',
      );
      log('Password reset email sent to $email');

      state = state.copyWith(isLoading: false);
    } catch (e) {
      final failure = Failure.fromException(e);
      state = state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      );
    }
  }

  void configDeepLink(BuildContext context) {
    final appLinks = AppLinks();
    log('init');
    appLinks.uriLinkStream.listen((uri) {
      if (uri.toString().contains('password-reset')) {
        Navigator.pushNamed(context, AppRoutes.resetPassword);
        log('correct link');
      } else {
        log('error link');
      }
    });
  }

  Future<void> resetPassword(String newPassword) async {
    state = state.copyWith(isLoading: true);
    try {
      await supabase.auth.updateUser(
        UserAttributes(password: newPassword),
      );
      state = state.copyWith(
        isLoading: false,
        isResetPasswordSuccess: true,
      );
      log('Password reset successful');
    } catch (e) {
      final failure = Failure.fromException(e);
      state = state.copyWith(
        isLoading: false,
        errorMessage: failure.message,
      );
    }
  }
}
